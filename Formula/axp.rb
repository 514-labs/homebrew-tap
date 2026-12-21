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
  version "0.5.1953-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1953-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "32b864564b5a2284cd304e96d2e001d4b3a62e1cbf4f87a6afaf432d04be8511"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1953-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ba25ac7c3140d7b148a111aa62ef1dd4261850da3bb30c13343eba792066caa4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1953-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "932588fa15b70a7c09f3e1ca97ec77963f6d9991aa501087647a281cf41b0528"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1953-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7f58e15211e703c563d40428064e37cf91e5f7db754d326d6a4e886bf4ae1b08"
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
