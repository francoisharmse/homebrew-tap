class Calweave < Formula
  include Language::Python::Virtualenv

  desc "One local, read-only week view of all your calendars on macOS"
  homepage "https://github.com/francoisharmse/CalWeave"
  url "https://github.com/francoisharmse/calcombine/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "3a3f897151b8eb6f884f5f75af75c5b0468b52168c0c19e2e85f9549b2fce919"
  license "MIT"

  depends_on :macos
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      CalWeave reads your Apple Calendar via EventKit. On first run macOS will
      ask for Calendar permission - grant it for your terminal or the app.

      Start the menu bar app with:
        calendar-agenda-menubar
    EOS
  end

  test do
    assert_match "consolidated agenda", shell_output("#{bin}/calendar-agenda --help 2>&1")
  end
end
