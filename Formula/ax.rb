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
  version "0.5.1906-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1906-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "10a4b7cb568ce40d7726d1d96fd24306b0bdb56980effcfa95dbc02a8e59c710"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1906-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c249dbb9db75909557ef2d69b0b4a8467f0b957e92bbe4a05c70bb70a5a5e6eb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1906-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6181fc8008713463d556041570aee1c3fed2321eec0753a0a7b9eaacd710f8f0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1906-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7f9d9fdd47ef77a7d1cde911b0daf1bb331a36fec655bcbdef491f9b78bcb58a"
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
