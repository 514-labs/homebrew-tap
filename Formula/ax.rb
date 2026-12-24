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
  version "0.5.2003-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2003-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "660e47505a26f8dc05d28d529a729ac30cb48555700be1dcb3f0613f12f82e2d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2003-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4363d4a249cb955fb0996a913b28a6f305882a0b5aea7a3ee839343c9cf408e8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2003-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "60d721f0981db21f5fab73e680f5685c535555b87153d08e14f3ef46ab15e6be"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2003-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0e1fbbaaf0a8122793d80960eb2917030e972c8857c42e97c2e1d5a76b9eb253"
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
