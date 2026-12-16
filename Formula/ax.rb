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
  version "0.5.1900-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1900-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ad87fdaa305364a7f982827f2e779ef70e99378a37fad71dc6d7adfeec8bd35d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1900-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "aeca5f85d76f43384bf4b9788f386ed48c7151147beec0d826cacd852bf8c4bb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1900-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e1ddaa417a9c62fedebc1ad13b895d48e6187736d40e97defd2cd1841cc87174"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1900-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5fa562d7a9d33655d0b3e4fcd4dfee0430c9b150d377164fb103d5ba4ed60b17"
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
