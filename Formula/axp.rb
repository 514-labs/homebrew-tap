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
  version "0.5.2026-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2026-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b36a4089faa8c4f8fce3a852c4bcb0e7aa99787f1d3d5d89e9d6c4645508a5d3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2026-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "de8b308a6e77b0fb238e770c98c51a079f0e9fcdec2df2b7b44619bb81b6cfc4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2026-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "49e23306302088e0993cd502d4aea2321bf1950861570d364e805ffa745ea96c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2026-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6cce3fbe89886ee1a097b33620692ae6281f849effc14d1d28aa4500b1debcf0"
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
