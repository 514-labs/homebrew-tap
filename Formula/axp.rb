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
  version "0.5.2070-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2070-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4c4e0a868a05c3232ad9676039e6a094b1fd81995d9f9cf501d856302e328237"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2070-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "aafb53be0d5aa28cc124a2a156721464fd8171e0027f0df78a4dadf4408354fc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2070-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3305a572f5f3cdb663263666773b3b2186e6f48a5f5c8a849c6ab38e2a3e6e53"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2070-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f5b07f4fc62ff2157dac0a01ce10bdff9a5af52c8444371ad1fd5576a4a2565f"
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
