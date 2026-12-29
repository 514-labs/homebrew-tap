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
  version "0.5.2060-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2060-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "b471240ede76ae9e85d06d7541a3af9ecd84710a043e85193becfab0c9420f1e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2060-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "38463d39ba990c556666a1af1408facb5cd5b19490300f8f787a4d3f923ed6bb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2060-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9ad8bca23f6978174d0201997f677d96f8186227fd1eccd5b2c7bfd6d5b8fb93"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2060-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2a90e5bb7a6b7d27d40896e24b021f65315a08a44933bebee46bc62bbc14a3c7"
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
