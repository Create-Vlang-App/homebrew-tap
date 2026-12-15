class CreateVlangApp < Formula
  desc "V-native scaffolding CLI for the V programming language"
  homepage "https://github.com/Create-Vlang-App/create-vlang-app"
  url "https://github.com/Create-Vlang-App/create-vlang-app/releases/download/create-vlang-app@0.2.4/create-vlang-app-darwin-aarch64", using: :nounzip
  version "0.2.4"
  sha256 "1e40ba124b06cc4fd476ff649f6d5fff42eb4105bb461b17c63323216965cf63"
  license "MIT"
  depends_on :macos

  on_macos do
    on_intel do
      url "https://github.com/Create-Vlang-App/create-vlang-app/releases/download/create-vlang-app@0.2.4/create-vlang-app-darwin-x86_64", using: :nounzip
      sha256 "16ebd7edd832cc79dd0d3c7de6180cb5615f55255527552dae4d4fd2b21a281a"
    end
  end

  def install
    asset = if Hardware::CPU.arm?
      "create-vlang-app-darwin-aarch64"
    else
      "create-vlang-app-darwin-x86_64"
    end
    chmod 0755, asset
    bin.install asset => "create-vlang-app"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/create-vlang-app --version")
    help = shell_output("#{bin}/create-vlang-app --help")
    assert_includes help, "create-vlang-app"
    assert_includes help, "list-templates"
    assert_includes help, "list-addons"
  end
end
