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
  version "0.5.1954-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1954-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ef904a4d77c92a7691f8ccf59da14f30bd71e5496ab7b7f6ab4f9bc56294961b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1954-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "12dc5c29bee9bd6f254b8a437973729dcb2e2a01629d316a728ad79019ba082d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1954-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a6ec809295b98fb0e908c19c3f0ac01e917c651da892a291aff3a3caf87b271d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1954-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8e1bcd3b16ecfce5bbde4ce971efa233e0fc4b08f6e81b3af8a3ae0a9ac066b0"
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
