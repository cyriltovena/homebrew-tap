class Bloodshot < Formula
  desc "Native macOS screenshot editor with pixel rulers and numbered pins"
  homepage "https://github.com/cyriltovena/bloodshot"
  url "https://github.com/cyriltovena/bloodshot/releases/download/v0.1.5/bloodshot-0.1.5-macos-universal.tar.gz"
  sha256 "354c95c47ff11d7f173f2d31627663b91d887348adf95f26ffe5945fae7fc693"
  license "MIT"

  depends_on macos: :sequoia

  # Relocating the embedded library would invalidate the app signature.
  preserve_rpath

  def install
    libexec.install "Bloodshot.app"
    launcher = (tap.path/"scripts/launcher.sh").read
    (bin/"bloodshot").write launcher.sub("@APP@") { (opt_libexec/"Bloodshot.app").to_s.shellescape }
    (bin/"bloodshot").chmod 0755
  end

  def caveats
    <<~EOS
      Run bloodshot --link-app to add Bloodshot to ~/Applications.
      Run bloodshot --unlink-app before uninstalling the formula.
      For Screen Recording access, add #{opt_libexec}/Bloodshot.app
      in System Settings > Privacy & Security > Screen & System Audio Recording.

      This build is ad hoc signed and not notarized. macOS may require approval
      again after an upgrade.
    EOS
  end

  test do
    app = libexec/"Bloodshot.app"
    assert_path_exists app/"Contents/MacOS/Bloodshot"
    library = app/"Contents/Frameworks/libBloodshot.dylib"
    if library.exist?
      %w[arm64 x86_64].each do |arch|
        system "/usr/bin/lipo", library, "-verify_arch", arch
      end
    end
    assert_path_exists app/"Contents/Resources/Flow.metal"
    assert_path_exists app/"Contents/Resources/Bloodshot.icns"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    assert_equal "Bloodshot #{version}", shell_output("#{bin}/bloodshot --version").strip
  end
end
