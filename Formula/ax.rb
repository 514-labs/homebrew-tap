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
  version "0.5.2031-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2031-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "39ac125785ff33c9c38df46ab24e4257ece1c1eb53b1f6383de41ae54848cc75"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2031-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "26e6b689fa14875a4a2efd50052cdebf8bc107306f993651b53a7afb627036b3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2031-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "10d01baaf277967da46dfca7a4bf93b04b1d2a30ecf56f1447ed688b63ce75b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2031-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b55342df8e2e4360741a0d06cbac6d8d7eadd95e5a691944d4117a9b705716d4"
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
