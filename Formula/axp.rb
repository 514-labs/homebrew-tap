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
  version "0.5.1926-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1926-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c95a6e6c684d4e714cf425dabe3372bfc4a9b3cc4c7927fb61b08c238ca862ef"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1926-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7b3274b550eb5b189ab94e592346c7bdf39d31873c1f4cc710da614b85f8970e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1926-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f1d9313acf3e72941a33c169081a807d6fb8136527042930d5636bc6765a05ef"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1926-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5bac96351bade13c9189dfe54f3cc54501c0a3a2d85faa514329d17b6129dff3"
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
