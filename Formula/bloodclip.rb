class Bloodclip < Formula
  desc "Native macOS screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodclip"
  url "https://github.com/cyriltovena/bloodclip/releases/download/v0.1.10/bloodclip-0.1.10-macos-universal.tar.gz"
  sha256 "4246164de2c72dcc56e11debe22d8b195ad04713af4dc9c425086c51efc282e5"
  license "MIT"

  depends_on macos: :sequoia

  # Relocating the embedded library would invalidate the app signature.
  preserve_rpath

  def install
    libexec.install "BloodClip.app"
    launcher = (tap.path/"scripts/launcher.sh").read
    (bin/"bloodclip").write launcher.sub("@APP@") { (opt_libexec/"BloodClip.app").to_s.shellescape }
    (bin/"bloodclip").chmod 0755
  end

  def caveats
    <<~EOS
      Run bloodclip --link-app to add BloodClip to ~/Applications.
      Run bloodclip --unlink-app before uninstalling the formula.
      For Screen Recording access, add #{opt_libexec}/BloodClip.app
      in System Settings > Privacy & Security > Screen & System Audio Recording.

      This build is ad hoc signed and not notarized. macOS may require approval
      again after an upgrade.
    EOS
  end

  test do
    app = libexec/"BloodClip.app"
    assert_path_exists app/"Contents/MacOS/BloodClip"
    assert_equal "dev.cyriltovena.bloodshot",
                 shell_output("/usr/bin/plutil -extract CFBundleIdentifier raw #{app}/Contents/Info.plist").strip
    library = app/"Contents/Frameworks/libBloodClip.dylib"
    if library.exist?
      %w[arm64 x86_64].each do |arch|
        system "/usr/bin/lipo", library, "-verify_arch", arch
      end
    end
    assert_path_exists app/"Contents/Resources/Flow.metal"
    assert_path_exists app/"Contents/Resources/BloodClip.icns"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    assert_equal "BloodClip #{version}", shell_output("#{bin}/bloodclip --version").strip
  end
end
