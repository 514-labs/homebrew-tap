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
  version "0.5.2013-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2013-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4a9622b28334833a435435bf2db9efa2e47cb8efb02e2ea620fa622fed71da04"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2013-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "bfc45df7b668ff85af67d1df10ed993a26a36039426b3c3f76ce43b3742efdf8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2013-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7c2c9ad37220dae295901a811f759553a4094f6deb1d818c33c0529ddcd8ae0c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2013-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a6af8ddfbd66507685675db72711794ddb4be06b0b5e0ce5970bf30953b4d938"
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
