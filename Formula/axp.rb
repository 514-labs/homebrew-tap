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
  version "0.5.2051-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2051-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "334bd41bcfc96cc7b5d8bb82f7fccbd0f051695e11cf16e3db16b74746612b03"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2051-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "299d7eca6b635ca0bce1d7582374bf2f83ec1272ee8c2a60b53b3fd4e91d4801"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2051-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c518d8cae7e4ccac53ed9b9b1fb3fc8f8706817eb53dda6baf541ee967fcb14d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2051-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3bc550fd5d90eabb21f789e70a0e6bf6f1bcd700ac578227c46ae5ef3188f521"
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
