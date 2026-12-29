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
  version "0.5.2064-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2064-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "dc7effc7e4db1b4ed4c0b60620d386fac69dfb169788fd905c082a381b27eb6b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2064-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2b2f3a4e0f1a54d4c198cf7a4eebfaf0d6ec3089f1670317a7f30c4388a16ef2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2064-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cf3511275ae4a77b06675661958216eff21542242369ec4e259e2aadd68a3090"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2064-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2fa4e10b734834d3bb78b43775b2f80ca396b0d266fd3e6ca57da848366e168b"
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
