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
  version "0.5.1946-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1946-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ced487812b946016d1d023f02d31b33995d5f6a10898328b53506b82e986293f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1946-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3eda367931a4ffed3def53c19fe553dc220e016776e81777836ac4ac228efca3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1946-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ae84ee6f033c074b119d552f7d47fb8569a9f45db0146a7097c6cc70fe4be293"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1946-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a25710d2049cf7057f98abc5b136fe6a3e4a2f270385464744f27d197b344cdb"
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
