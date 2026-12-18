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
  version "0.5.1927-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1927-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "212d760569e524991d7d690b81cacc018fc24c128da53be9c8d2c998b33bec33"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1927-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a9a51c355c959e414f378513c53db14b9cf3e2d08818eca5cf43d2ba87663eaa"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1927-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "70cd4c693be9ff0032818a1378e93f4076fad4efca42e5b646821a9b618dbe37"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1927-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fb71e6ceaa106c6b3b836edc87f86207576a3da41591fa4772efd9e50524d173"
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
