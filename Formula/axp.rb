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
  version "0.5.1906-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1906-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "7031a2817c899b77e8e31a00b93880c252b460b1939cde4c07bbb45b51d0f099"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1906-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ae40192c25cd9db32b4e922aa184220e9cd6a75d0dbab7483c88edbe261eff6a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1906-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "67b42732734e1881811d518b2a3091c90506f7330fae781d1684050ab683dfbc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1906-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8b171dc09fb8655629c244bd46fc39dd4f5ee902f1aeb18b016fe54dc057d0a2"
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
