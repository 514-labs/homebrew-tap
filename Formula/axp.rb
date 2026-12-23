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
  version "0.5.1989-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1989-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e0bc02df385b73bf83e7c042cc7838f5004b7601fd4536751d065075fb2769db"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1989-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "86d9d1ba69773e461ee244c32f6574fc67917a02d37d079fdaa613cf19ad9303"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1989-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6ef4600ab40fab15420278278197601aa412c236f9989378784917b5ba9e727f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1989-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "92ca809d6fa30409fd0fd08f548c944ab67bf5e9ccb0ed942c48595db382261d"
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
