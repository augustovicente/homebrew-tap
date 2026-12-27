class Lanemux < Formula
  desc "A local OpenAI-compatible AI gateway with selectable cost modes"
  homepage "https://github.com/augustovicente/lanemux#readme"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.3/lanemux-aarch64-apple-darwin.tar.xz"
      sha256 "9692fecfd76e647f097c1768a807c61f61ad4942e614b1510e7dce749e1fa21e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.3/lanemux-x86_64-apple-darwin.tar.xz"
      sha256 "8bacb746b0d6cb01121134f90153c32874e6eddfc1a39c120b590f94cf3c62ba"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.3/lanemux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "188efed558ea2e4eb39b4a81089d6d1bd6e5ad1501a282a0f3bfac8fb2540019"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.3/lanemux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "46185d36c7221525ad22a0ef4b8bfd9645e1c21220a1d42532b9f529677fc236"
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
