class Termpdf < Formula
  TERMPDF_VERSION = "0.5.0".freeze

  desc "Terminal PDF reader using PDFium and the kitty image protocol"
  homepage "https://github.com/NiJingzhe/TermPDF"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-aarch64-apple-darwin.tar.gz"
      sha256 "da1806002bf20bc523e700ffbf74f8783582f57db5a316e595ac1f09a973e406"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8258e39e58d2b3623663f3a2184b7e53e5c780633f2772d1923cd079af24e79"
    end

    on_arm do
      url "https://github.com/NiJingzhe/TermPDF/releases/download/v#{TERMPDF_VERSION}/termpdf-#{TERMPDF_VERSION}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d443597926fce0f0ee0f00136babee3775662829191dd92c860a67a94bf753ac"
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
