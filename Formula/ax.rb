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
  version "0.5.1944-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1944-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "7a397b758ab51b869ca1123eb6948cd13d5938d0b13150b0360fa1e7ce34470a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1944-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "33d92ff0e0ca57e00ec61663007c1611bca493f827a42e8a6c074731b956f703"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1944-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9af213a1b3e7e5fa5ce724c9a6e01673086aca1efcccf71187d516eb26219979"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1944-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "36c10a11686005cbe34342e06d6aef6e11731e2c8ad7c5f44454932f887a83bd"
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
