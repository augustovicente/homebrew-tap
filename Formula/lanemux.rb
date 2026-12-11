class Lanemux < Formula
  desc "A local OpenAI-compatible AI gateway with selectable cost modes"
  homepage "https://github.com/augustovicente/lanemux#readme"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.1/lanemux-aarch64-apple-darwin.tar.xz"
      sha256 "609997484c94ad21926097a69e590453fd773893830b76b2c8f738a57232aa53"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.1/lanemux-x86_64-apple-darwin.tar.xz"
      sha256 "2c8b09fa1d1ae3bcc1a5d90ce2694990c9df03dd75fe6cbf4e70a742702ff65e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.1/lanemux-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f4c2d73ae11aa796d11abec1b9f6913dfd3660c6ec4317a17d0fab89b9bf009c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/augustovicente/lanemux/releases/download/v0.1.1/lanemux-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c4cdfe0c957e948760c18874e7ed7da2557095a4e7c1cc955ec066debe486b71"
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
