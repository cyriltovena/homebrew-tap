"""Advance the tap to stable universal releases without running downloaded code."""
import hashlib
import json
from pathlib import Path
import plistlib
import re
import subprocess
import tarfile
import tempfile

# The display name and bundle ID can differ from the package name after a rename.
APPS = {
    "leech": ("Leech", "com.github.cyriltovena.leech"),
    "bloodclip": ("BloodClip", "dev.cyriltovena.bloodshot"),
    "pulse": ("Pulse", "dev.cyriltovena.pulse"),
}


def verify(app, version, path, digest):
    data = path.read_bytes()
    if "sha256:" + hashlib.sha256(data).hexdigest() != digest:
        raise ValueError(f"{app}: GitHub asset digest mismatch")
    root = path.name.removesuffix(".tar.gz")
    executable, expected = APPS[app]
    bundle = f"{executable}.app/Contents"
    binaries = [f"{bundle}/MacOS/{executable}"]
    with tarfile.open(path, "r:gz") as archive:
        for member in archive:
            if not (member.isfile() or member.isdir()):
                raise ValueError(f"{app}: unexpected archive entry")
        archive.extractall(path.parent, filter="data")
    base = path.parent / root
    if app == "bloodclip":
        library = f"{bundle}/Frameworks/libBloodClip.dylib"
        if (base / library).exists():
            binaries.append(library)
        elif "libBloodClip.dylib" in subprocess.check_output(["otool", "-arch", "all", "-L", base / binaries[0]], text=True):
            raise ValueError("BloodClip links a missing library")
    target = base / f"{executable}.app"
    info = plistlib.loads((base / bundle / "Info.plist").read_bytes())
    if info["CFBundleIdentifier"] != expected or info["CFBundleExecutable"] != executable:
        raise ValueError(f"{app}: unexpected app identity")
    if info["CFBundleShortVersionString"] != version:
        raise ValueError(f"{app}: bundle version does not match tag")
    subprocess.run(["codesign", "--verify", "--all-architectures", "--deep", "--strict", target], check=True)
    for name in binaries:
        for arch in ("arm64", "x86_64"):
            subprocess.run(["lipo", base / name, "-verify_arch", arch], check=True)
    return digest.removeprefix("sha256:")


def update(app):
    repo = f"cyriltovena/{app}"
    release = json.loads(subprocess.check_output(["gh", "api", f"repos/{repo}/releases/latest"]))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        return
    version = tag[1:]
    suffix = "-app" if app == "leech" else ""
    name = f"{app}-{version}-macos-universal{suffix}.tar.gz"
    verified = None
    for package in (Path(f"Formula/{app}.rb"), Path(f"Casks/cyriltovena-{app}.rb")):
        cask = package.parent.name == "Casks"
        body = package.read_text()
        pattern = r'^  version "([0-9.]+)"$' if cask else r'/download/v([0-9.]+)/'
        old = re.search(pattern, body, re.M)[1]
        if tuple(map(int, version.split("."))) <= tuple(map(int, old.split("."))):
            continue
        asset = next((a for a in release["assets"] if a["name"] == name), None)
        if not asset or asset["state"] != "uploaded":
            print(f"{package}: waiting for {name}")
            continue
        url = f"https://github.com/{repo}/releases/download/{tag}/{name}"
        if verified is None:
            with tempfile.TemporaryDirectory() as tmp:
                path = Path(tmp) / name
                subprocess.run(["curl", "-fsSL", "--retry", "3", "-o", path, url], check=True)
                verified = verify(app, version, path, asset["digest"])
        line = f'version "{version}"' if cask else f'url "{url}"'
        key = "version" if cask else "url"
        body, count = re.subn(rf'^  {key} "[^"]+"\n  sha256 "[0-9a-f]{{64}}"$',
                              f'  {line}\n  sha256 "{verified}"', body, flags=re.M)
        if count != 1:
            raise ValueError(f"{package}: expected one {key} and checksum")
        package.write_text(body)
        print(f"{package}: {old} -> {version}")


if __name__ == "__main__":
    for app in APPS:
        update(app)
