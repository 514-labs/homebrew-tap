class Dnsglobe < Formula
  desc "Global DNS propagation checker TUI — watch a DNS record propagate across 34 public resolvers worldwide, on a world map in your terminal"
  homepage "https://github.com/514-labs/dnsglobe"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.6.0/dnsglobe-aarch64-apple-darwin.tar.xz"
      sha256 "a924ed49d381293775ca170c53fe8875146664b2a1987a2cda132c0a598e36f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.6.0/dnsglobe-x86_64-apple-darwin.tar.xz"
      sha256 "a55c62c213cab1fd3a2fd1726f7a56ba3778e7ab65725185d47fccd0706f63a3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.6.0/dnsglobe-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d452cdd888cea3c74bf7982b9cac0aa8adbde153120b1d1afed482593315700d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/514-labs/dnsglobe/releases/download/v0.6.0/dnsglobe-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b688293d52a8d7546cc95e14381e7ad18dcddcd954c15bc4c858a816e1554477"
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
