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
  version "0.5.1864-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1864-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8f4b82b4346183729d9b9b9bcecff3cee6a030d96fa28b3857aae1635899a4f5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1864-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "662316b0584c61563fa01240c3476dbc91b6a59228f312b0c90d483360c5e2ef"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1864-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b1374374c3cb9969a3ecf30d12b41d1d694ab8ca9b42b236f524cfb51d609e2f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1864-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1a6658590e24b45e6aabf0ce6b7ea073acc5e53de517bbfe524e4de5aa3de2bf"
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
