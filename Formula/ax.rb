# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2004-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2004-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "cf444b691bbf49e7dbb51f11a22cae3fd1f2d461c5e0978cd85b118521afc91b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2004-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fb19e9448c129658851da60cc404036249412bab89e92271018e665fec037566"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2004-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e2284fe881080c8240030e5fd748a1ff0e6b7333ab19f9b151c56d669cd6bdd5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2004-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "729f68b611a249294bebb6966957c12a9a43db334597cb98e2b41bda22f86db2"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
  end

  def caveats
    <<~EOS
      Sign in:
          https://app.514.ax/sign-in
          ax auth login --token <token>
      Then get oriented:
          ax auth status

      Next: create your first experiment
          ax experiment create my-first-experiment --template cli-install   # see --help for the required flags

      Learn how to use ax: `ax learn`
      Already have experiments? `ax experiment list`
    EOS
  end

  test do
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
