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
  version "0.5.1979-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1979-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6d5618af4d150e6d1c365fb40961bd5f75975495e1ba9461b17cf73cd2aace0f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1979-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3455e37bde606d6b19df804cc7ecd3b4b6da4a1c781a692240213b495b20bc7f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1979-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c4bc7039809fe80373ec30e0acd1c91ca55fca8f1e2a4a78da632fc6c69e3901"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1979-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ddbf5d91a2f34642d2af7540bd9abb00949f9366096907a29c42ed3a47cdd55a"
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
