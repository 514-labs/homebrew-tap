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
  version "0.5.1931-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1931-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "dc65950b4b057288c582cd6fde528df4c617bd64604c1ba3224e18bded9137e8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1931-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fe49566f095ce9db0fa0fc2554cef349c4106afef31bf7d2e88e5384e8ce8c99"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1931-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8f1e1ece8f7e20b15ad0ad3eddf9762626c357c20d181fc05c5e8f8f7e3f05b3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1931-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1125f636357c8ff70e7bb8a541839ab37fdfcdccc06d08e1660824d604bd1550"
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
