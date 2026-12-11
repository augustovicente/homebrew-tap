class Lanemux < Formula
  desc "A local OpenAI-compatible AI gateway with selectable cost modes"
  homepage "https://github.com/augustovicente/lanemux#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.0/lanemux-aarch64-apple-darwin.tar.xz"
      sha256 "cee21ebf7845c77c05ebaac96ca7b03d3a889e700e82520db4a8fdccbcad57b5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.0/lanemux-x86_64-apple-darwin.tar.xz"
      sha256 "55f37d2add0d1b6389cf8434d4ca3a68321cbe90d20a810d06721fedf1c4b287"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.0/lanemux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a53ef165715e40b8c42a106908a02b1603eae60fd6782b3bf77384c7b2cc119b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.0/lanemux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ff1a063bc510063a58cb83883012b1aae087e0b775a52387c067c8ec4bb2f84"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lanemux"
      bin.install "lanemux-apple" if File.exist?("lanemux-apple")
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lanemux"
      bin.install "lanemux-apple" if File.exist?("lanemux-apple")
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lanemux"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lanemux"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
