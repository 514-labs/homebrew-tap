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
  version "0.5.1960-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1960-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4009d5d8cc44761e8586c6f7edb73cd6cb0e81179b2613592c5088a14bf468fc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1960-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f56b2f25fd8d9edbf4d2dc557a7af347939632f9307eac4530e361efd080a3b4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1960-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "efbc8373b2f7ff50a85f3ea10925282fdc1796bbc121071d786817b3f8f33229"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1960-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bfb3f48d9712f430bdc9a77c121ce9bf5c4c15bb2c2e9b1a4cad3de20d77109c"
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
