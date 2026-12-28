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
  version "0.5.2049-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2049-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "170dd3038ee632ec7c281a1ef8b12719049e07d463fcef8cfb938fcf9a22fa4a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2049-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "90626d4074239f7bdd240aa348e57262a53f78644bf31f457563bdfb324b20b5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2049-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d976523b122a8c36e79d09e078294b2a1013c04f34d98d096e0f38bd0e1a5662"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2049-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "03730b1dc4e673c0eb12a12b281615f4a586bde686afde3fedf1fb0d94f89dc2"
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
