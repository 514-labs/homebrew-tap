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
  version "0.5.1823-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1823-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5596c28f5269491258c7fb6305cc3a98635c8825e12cd2347d8031da042bef7a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1823-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c04e04775b5b1a12776f83ddb3f09039e19e1fa2f1c7ff9e4c74d6b664179abc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1823-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "44f63cab38a5f46c96c37493005e4de5e1307757329bcb7c7649d89d5d047047"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1823-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7e9d25f668005bc7eb02f5a89a68b9fdd5a321d06891dbd755bbb5625fb22871"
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
