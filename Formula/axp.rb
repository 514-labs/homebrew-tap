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
  version "0.5.1845-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1845-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "68a00be3a922b5bb49e9231bf53276108f8ee16534ff0c8899d6e523fc0b0466"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1845-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1b4067095f13fc322cc013e26c035fd51531806793d2f96665d69ff4c6af9c98"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1845-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0e28e2ae732c71a69087a8e7236fd0e8630072c59cb4a876988750599bdf151c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1845-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7b11d385cfcc548bcb6d488fc95c2f084349b2891db420605771245e1b60a191"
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
