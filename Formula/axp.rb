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
  version "0.5.1916-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1916-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "de5c50e83f0ca391de1b89aa61b57e86bf7b0d52b1863db20b2d1daa4134fa33"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1916-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fb851fe9c30537563e5d0083c85ef613035dbd140c8df395f3783460d690bf9b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1916-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "57182803f89cd99cc8a78861ca1b8c9a5c0529e6f95d1cc4474b4ba8e1356366"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1916-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0f36039427234bd6f02787180a1bf637718274acc434fd66300e51d608d494f5"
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
