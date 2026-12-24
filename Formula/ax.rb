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
  version "0.5.2008-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2008-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c8ac0c7d7637140f2ac4779604585bf2bd03dce58ff1d538fc3a7d6e3bc6671f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2008-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "25f6f48a647dbc369ed55fac5f462a3fb4e0f22e3879a153f0eab581f71af738"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2008-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fcf3733dbc5809f7246e3ab369edd435206c658163ecc54668249be308b64db1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2008-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "adb11e11c57ed3a25093b95640755d634e077cb2c56d441818ed44715471994d"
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
