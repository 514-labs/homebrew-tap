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
  version "0.5.1940-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1940-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a6a1ed8e308d20bf0df2d82f837e659dc3c54307d5b5764eb2d9ef15a32d16f3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1940-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "946eeb505be014ef6f6e23f2902d117e4c4f253996cf85cafd16cd128485a424"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1940-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ae9081a176d0b90b89130f8cf101cc984646327c7e16e48db5adb8043343a0e7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1940-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "af168b326cf0d47f4f2b7aaeb82279d67223f0c3631b947d3ec02d1fa57437d4"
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
