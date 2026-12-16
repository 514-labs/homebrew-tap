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
  version "0.5.1892-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1892-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d34ff0089558162733533cf1fbcacd67dc24469a4cede6aa92bd04297213967d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1892-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "02dbc4098475f3a307222c0a403ecfb2d1c2bd8cf86049fb2246223f0520d8d8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1892-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d5dceb802c90d645f3afb113acadad7fbb8204e3919e2ef7c8c31aeb66ce399a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1892-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b01c1ce1c52eedab9a2b7445541f064a794a7bafe5adab7e8343b09f011811b9"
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
