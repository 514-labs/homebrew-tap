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
  version "0.5.1871-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1871-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "30f435a44c1beda48545d827d6acda874764daaeab25978a91a4093c7460683f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1871-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "83fc0afbb24185d351efdddbfc8372850318a79f3a0e21c8cf46f2c817b459fd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1871-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "27c3bdc461595bd7462a8ee515d8fe1ce8922465c986d7b0c17a5a3d6880b863"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1871-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e9e380a256fd1de80fc487ca1d3208a8db417de02d4fa22f2cfbeaf61ba10184"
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
