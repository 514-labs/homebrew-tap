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
  version "0.5.1978-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1978-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ba6d090e0eb8cfc850a9fb6771c8aaed64e4e8eb8d265529d766e68e7c274979"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1978-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "5ae9a9d317f656b9b48ccd771826fe17f91a305e3382e50af9896889a532e95d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1978-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e133ba09cbcc89e51e20ac12477afe9f1f7c422327372b61d61a19cbbc4c51ab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1978-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3f8efb9326110e7f649a365123dfbe71ab91420e75d92e7d355c96d05e7bb481"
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
