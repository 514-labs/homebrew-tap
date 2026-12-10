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
  version "0.5.1847-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1847-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a8d114995464bb5f891eda51bbda96e94057194b989c1a6715488538087561bf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1847-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4fb0539f51e88e96aea919736bae3d1bc8e222b405602867bd16fbce88bc4ed8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1847-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9a0b6a952869b70994e6e610fbdc2bf4285894c6aa98eb44b5d01f46fa8f149c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1847-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7151480ff6828a1baf587ea8aafb16e396d178ae1deaab3b6d5cf56adfd89a5b"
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
