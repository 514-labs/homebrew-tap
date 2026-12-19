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
  version "0.5.1940-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1940-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ebe5a4299f59f66ad125e03c7e5172815e7a183faba4a79c48472111f77c2829"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1940-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b1c2e119689751542b404911ac27c7264ffbd8e609698ac2b7747991b7f4d6e0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1940-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "229e44a8944a14ae60e8511add05567bf44a98928a25f39baafb145198b59954"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1940-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ed4302d6747ea9fe43f741c7afefd5a01cafdaca55d80e77ad96b7a41a1f319a"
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
