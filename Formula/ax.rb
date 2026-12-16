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
  version "0.5.1903-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1903-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2de8d0af32287184e9d933f2e319273327acd05da6ed5b1b170f64797baafba2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1903-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e3ae965fa24195e0cb0f18b27ed5ef3674cdece5a3b919ab12b557bdd239c82a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1903-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "242b89216ffdddfdd2c2f040c10a846a8e0fa3f8b753533efc1df2fa074fdc07"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1903-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0278bcd268ed1faf51c4b6f2bd44fc3e5a17baf9b1b20e95b046c8110fb1a00c"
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
