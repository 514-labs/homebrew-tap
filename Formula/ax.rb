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
  version "0.5.1891-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1891-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "123d33b3812f968cd7945a3522bfedcdb0cdbb9af45ac4707ac9d9e8954f5e2e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1891-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4852f48f93d0f0ee59ffb3288ff52dd48224a68675f226ce889ef2248d344eb7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1891-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "606698ff22672df5c71ff1426c7b9b79ec776880ad02a0ea56272fa2914f60cf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1891-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c4a1228c47da03839a4fac9b8d26ecddb2908515d454ba99a4e2112e60bca391"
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
