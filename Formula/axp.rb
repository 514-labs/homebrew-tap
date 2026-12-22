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
  version "0.5.1955-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1955-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6e39be74edc1264b820bdad7d6cb770957819f79f808843b34a0f3f9db22d93c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1955-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cc90bce6ecc39feeff46ee335d03b146cd4bbc1549d47723af56d6f9c512b12a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1955-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "93e98d4ad6dac68dc2d003259d99c06ca16b83c712319dbd9eb95a28c4e73d14"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1955-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c838937fc18b567c2679e06d99ca3e4357e42508c2ad8a176dabc61bf4f8b2e1"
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
