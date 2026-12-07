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
  version "0.5.1840-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1840-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1652cf88b74313c283c48777fd16529b8e2f4431f21496f471836c138a1cefc9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1840-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fa9439e437f0e513c1d5e11c70e08615dee3b6a360830c2d3b471f8c56aa0250"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1840-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9ee7f863bd4f787ecbb7153a5d52130a6175d7438c350d80f846dcade780af91"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1840-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a5eedfec5c58a0bdd12c553a91dc153af7a715b49988f8605945fc0db7ad617a"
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
