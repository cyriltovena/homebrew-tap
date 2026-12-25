"""Advance the tap to stable universal releases without running downloaded code."""
import hashlib
import json
from pathlib import Path
import plistlib
import re
import subprocess
import tarfile
import tempfile


def verify(app, version, path, digest):
    data = path.read_bytes()
    if "sha256:" + hashlib.sha256(data).hexdigest() != digest:
        raise ValueError(f"{app}: GitHub asset digest mismatch")
    root = path.name.removesuffix(".tar.gz")
    bundle = f"{app.capitalize()}.app/Contents"
    binaries = ["leech"] if app == "leech" else [f"{bundle}/MacOS/{app.capitalize()}"]
    if app == "bloodshot":
        binaries.append(f"{bundle}/Frameworks/libBloodshot.dylib")
    with tarfile.open(path, "r:gz") as archive:
        for member in archive:
            if not (member.isfile() or member.isdir()):
                raise ValueError(f"{app}: unexpected archive entry")
        archive.extractall(path.parent, filter="data")
    base = path.parent / root
    target = base / ("leech" if app == "leech" else f"{app.capitalize()}.app")
    if app != "leech":
        info = plistlib.loads((base / bundle / "Info.plist").read_bytes())
        if info["CFBundleShortVersionString"] != version:
            raise ValueError(f"{app}: bundle version does not match tag")
    subprocess.run(["codesign", "--verify", "--all-architectures", "--deep", "--strict", target], check=True)
    for name in binaries:
        for arch in ("arm64", "x86_64"):
            subprocess.run(["lipo", base / name, "-verify_arch", arch], check=True)
    return digest.removeprefix("sha256:")


def update(app):
    repo = f"cyriltovena/{app}"
    formula = Path(f"Formula/{app}.rb")
    body = formula.read_text()
    old = re.search(r'/download/v(\d+\.\d+\.\d+)/', body)[1]
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/latest"]))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        return
    version = tag[1:]
    if tuple(map(int, version.split("."))) <= tuple(map(int, old.split("."))):
        return
    name = f"{app}-{version}-macos-universal.tar.gz"
    asset = next((a for a in release["assets"] if a["name"] == name), None)
    if not asset or asset["state"] != "uploaded":
        print(f"{app}: waiting for {name}")
        return
    url = f"https://github.com/{repo}/releases/download/{tag}/{name}"
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / name
        subprocess.run(["curl", "-fsSL", "--retry", "3", "-o", path, url], check=True)
        sha = verify(app, version, path, asset["digest"])
    body, count = re.subn(r'^  url "[^"]+"\n  sha256 "[0-9a-f]{64}"$',
                          f'  url "{url}"\n  sha256 "{sha}"', body, flags=re.M)
    if count != 1:
        raise ValueError(f"{formula}: expected one release URL and checksum")
    formula.write_text(body.replace("  depends_on arch: :arm64\n", ""))
    print(f"{app}: {old} -> {version}")


if __name__ == "__main__":
    for app in ("leech", "bloodshot", "pulse"):
        update(app)
