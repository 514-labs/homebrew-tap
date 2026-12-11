# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1853-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1853-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ef70c58031a692f0f7c2f1065ee94827d547a04074c9a2980b2f54c59015b37f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1853-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "251c7034c1b6964b5bcc3e7c9990afd17e81194364fb4bd4e575d3d37e4264cf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1853-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "438b9c363ab45749ca91273a4aae57dd8b260f8f11acf6e3750bcee175f4bf41"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1853-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9f126582ac9faa6c18b9dde00cb71adedf6e00ee35f4999d9ebe128f8a3eb586"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
