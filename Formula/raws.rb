class Raws < Formula
  desc "A Rust reimplementation of the AWS CLI"
  homepage "https://github.com/alechewitt/raws"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alechewitt/raws/releases/download/v0.1.0/raws-aarch64-apple-darwin.tar.xz"
      sha256 "604de030227a525a98af2c55f08e9c5264f543f0bde2b905af13bdedcb5dc191"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alechewitt/raws/releases/download/v0.1.0/raws-x86_64-apple-darwin.tar.xz"
      sha256 "beac5021a15f4fb7f3ee3bb7f38fe775f47f6be2f72f31856a5cf087f7a1c952"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alechewitt/raws/releases/download/v0.1.0/raws-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "00e4dbc726988131da5599b6d1385a1f547a531a627a8173bf2ae66191ed51d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alechewitt/raws/releases/download/v0.1.0/raws-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7e4b828057cc69d0b73f36baead22f0c746284935d50d913b0cebda72679d5b0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "raws"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "raws"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "raws"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "raws"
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
