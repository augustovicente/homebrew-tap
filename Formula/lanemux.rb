class Lanemux < Formula
  desc "A local OpenAI-compatible AI gateway with selectable cost modes"
  homepage "https://github.com/augustovicente/lanemux#readme"
  version "0.1.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.4/lanemux-aarch64-apple-darwin.tar.xz"
      sha256 "91834605587843195e024becfff7a8473c20ef5400cc45fd9294daeefbf76c86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.4/lanemux-x86_64-apple-darwin.tar.xz"
      sha256 "a19533b4194838bb2aca7f1b61d0aaec6c3df8446f160a37f5b910be025e6130"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.4/lanemux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3c7f1c504373a405dd6d6fa596a7adb0c31a339ab5a97c1e85adcd52a31d8c96"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.4/lanemux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b99a2de43e913f2139d255af538dea42506616a63d9232a91fe385fb64d9d705"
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
      bin.install "lanemux-apple"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lanemux"
      bin.install "lanemux-apple"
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
