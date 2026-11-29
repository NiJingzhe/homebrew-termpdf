class Termpdf < Formula
  TERMPDF_VERSION = "0.5.1".freeze

  desc "Terminal PDF reader using PDFium and the kitty image protocol"
  homepage "https://github.com/NiJingzhe/TermPDF"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-aarch64-apple-darwin.tar.gz"
      sha256 "09aa49949ca0b04318034b211132f3c80983e8e1402cd2adb7961e7fcdfc10f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac4828f8dc8b471e2b438005a08015a91e3e0a61345edcc707880fd674bad3a6"
    end

    on_arm do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ae285250c6934c196372b847beb648839e279a29774891a0f820b4d40d0dbd8"
    end
  end

  def install
    libexec.install "termpdf"

    if OS.mac?
      libexec.install "libpdfium.dylib"
    else
      libexec.install "libpdfium.so"
    end

    (bin/"termpdf").write <<~EOS
      #!/bin/bash
      exec "#{libexec}/termpdf" "$@"
    EOS

    generate_completions_from_executable(
      libexec/"termpdf", "completions", base_name: "termpdf", shells: [:zsh, :fish]
    )
  end

  test do
    assert_match "Terminal PDF viewer", shell_output("#{bin}/termpdf --help")
    assert_match "#compdef termpdf", shell_output("#{bin}/termpdf completions zsh")
    assert_match "complete -c termpdf", shell_output("#{bin}/termpdf completions fish")
  end
end
