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
  version "0.5.1813-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1813-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "dae520bc4c193ccebc7ac6d1f18d5d953f305525e4170d2ddf6aae696a542b1e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1813-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "bf6c391cc660a6bfc734e547a1303cd3598d7f54f192e76b43af332da7d47026"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1813-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9f169b910dbe51b634a119616cb7606b239bc2c2fec1645a0de7ad811c804e85"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1813-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3a807e752cb91ba3482d61c0b54b0dea59a760b25b7e619ef2c415bb37d6e779"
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
