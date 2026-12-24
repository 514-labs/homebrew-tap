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
  version "0.5.2002-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2002-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "93eb0f3bea966b22dd9b0eb91e756b7fbc7873da57f86952ab60c44fc72be4b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2002-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5df95929c5d91eb47b059138d91a6856a03be71394c372fbef2ed0b15dfb6196"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2002-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "85f24aaf5f71fdc0e344cfa10815ab347174f9fc8b15b78ccbddc7a25b2145a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2002-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f41e38ad6c6efde65f740c5e67bc778687a2e7e76d0d5357504ddb7e4d6330a3"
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
