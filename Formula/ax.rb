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
  version "0.5.2091-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2091-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1d7028637bf6228306a326490f23eb45779c89c7909fd27ca2fa2125e8495820"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2091-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a3420d7ac515b52271c2cf7fd3b7ec55d97159309a797155c6376b3620a784bb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2091-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "70c8f958449d9188ffba5d5e39cd39efae59ba67790991ad82878585b1b45b78"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2091-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "51f4b6ebc42163c0eaf447bd8dd4e1d9ee10ac407b973d973f0a41b64b78d52b"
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
