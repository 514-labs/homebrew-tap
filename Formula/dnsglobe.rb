class Dnsglobe < Formula
  desc "Global DNS propagation checker TUI — watch a DNS record propagate across 34 public resolvers worldwide, on a world map in your terminal"
  homepage "https://github.com/514-labs/dnsglobe"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.5.1/dnsglobe-aarch64-apple-darwin.tar.xz"
      sha256 "53a39493c3f64a181cb453ad0269aaae29f1af695e4832b4a5ca101f78138929"
    end
    if Hardware::CPU.intel?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.5.1/dnsglobe-x86_64-apple-darwin.tar.xz"
      sha256 "7cab02d087c7fb7db837b78eac267a1a30e301d029f6c4d31797b03d28990e6f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.5.1/dnsglobe-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6ad398aebcae7f2dd94c3f262d2f1d437110451b414de9280ddb4e565a600753"
    end
    if Hardware::CPU.intel?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.5.1/dnsglobe-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7bbeb6b75dd00c68142c968c1484407264dd65660714b4a77e5a843eb17cef92"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "dnsglobe"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dnsglobe"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dnsglobe"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dnsglobe"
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
