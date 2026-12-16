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
  version "0.5.1907-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1907-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4fd124e19452952fb76bebc85bd9f6f8d8ea6fc9b265fa874869f831f4b50aff"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1907-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ce423626514d7e7bd5c7b25ad2013b10c03adf32a6da89b0ed317f872e0a6fb6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1907-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e4976ffec47f77161f0696b64a1b632d5bc0c1bcc6e52d4d034924f597da5a64"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1907-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "68b6862d9ddee4f08fa6c472c8eba0e79263280f48b3120f2536b68411159067"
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
