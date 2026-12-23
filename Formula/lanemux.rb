class Lanemux < Formula
  desc "A local OpenAI-compatible AI gateway with selectable cost modes"
  homepage "https://github.com/augustovicente/lanemux#readme"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.2/lanemux-aarch64-apple-darwin.tar.xz"
      sha256 "c2d9f0bd8771926f25bbdbdd1da2a5d4760337ddf111639bb790a7fbdaaeb94c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.2/lanemux-x86_64-apple-darwin.tar.xz"
      sha256 "ec7165b4c8b5e14096c8748067f203473ff89fb45bfc4b1fc2e6343f1c7d1aa0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.2/lanemux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d0fe98bf762e95423288336e49d35c228564dec0753753585cda49b2e4061dea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.2/lanemux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bc4f64eb8aeaa303c8d473f40a3b87eab53f812355e05a192d97e93b04112634"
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
