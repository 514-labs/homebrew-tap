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
  version "0.5.1958-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1958-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "34d0b374434b1846584bf331453ef2f6cbfb55e01149c4b6e1f224963f941225"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1958-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fbbb3eeb63890aef5032975278388406fce271f35ca9280fb78a3bf6afc98f54"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1958-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b3a3f66b97f930b166ad8f0800f7b3f388c4d27914f7f6c3248354a7b17b42f4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1958-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0054211ce2168218e400f0dc2987793c1c0c60d049019997d467d46079bea8ce"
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
