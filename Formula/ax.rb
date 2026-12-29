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
  version "0.5.2071-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2071-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f2614d39fc9593d88a3c7338a3b3689d2f4c0616c3b7b352e57c2e0453c3775d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2071-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d943f84337f0a01959b0e89e1504e74244a83dd001b8e6f2c64b183640854233"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2071-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "98d1fc558d79ebefd9ab192361052bbf40befad390fee64c8ed1a2a6db58a9e9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2071-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "56c099c8da023a121d10fc35b44e77ca8cbfcc5a2df0ddadebadcab997a660a5"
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
