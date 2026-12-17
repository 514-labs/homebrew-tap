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
  version "0.5.1924-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1924-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d51275ecbabaff93752db622b089ee5020d876cbfd97b0a24def4cd1e211ba1c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1924-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "bc9875317b7073d13ff7f0da462088206616810cbbaafaf0130325477d7b2fd0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1924-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f4b7e16ec3667b9a989eab799fb79b823b3878bf00744709200c48d6ca98cef7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1924-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "eded9ee27c964a2ce986b982931f3146a20d9f8281d499e8ed6d657d46fe36e0"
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
