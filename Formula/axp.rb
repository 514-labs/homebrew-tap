# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2089-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2089-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4597325f5080cc8d085b8f9280c745f16c5097312f3c286a81c7d4a46b22eaa9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2089-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d230302c62ed552a52b94c301532214cbf7cf1a97a3c1333ed5bfdb928581509"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2089-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0b50cef7af39dab1c1db250ce0d4cb679ea2c17d2f1d25f21654ff456ab4ef42"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2089-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5ca230f7005f516dcdfca1844733782b08bc733d708ecda1abae5c48e808b2c2"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
