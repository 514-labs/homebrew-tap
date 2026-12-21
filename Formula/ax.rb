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
  version "0.5.1948-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1948-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "26d9b69d27f0fb75a57a20814c3556c945bbf78a10a959a95069f3b6a22913fe"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1948-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "14877f18cf24a0e5efae377873c78c1373cb224f5ffc7ba5b65f6d97fe983f20"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1948-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5ebdc0a7bf448cf17afc650e143eaec1a035735a788718bb31393a477dffa75b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1948-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b0493cf52b32e6e38f62c4c682d1870a7a6a1b79291bf10a009b90794209d8f0"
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
