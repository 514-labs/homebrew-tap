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
  version "0.5.1814-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1814-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8f3e540077cbfd727646d8681cb94a9afaa33426970580cbb41ae38b3a83c0d7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1814-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6a37cfb5e094de0ee1c3b3a21d0a6904da99e3e58e0a77c9c123f4148c26ffe5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1814-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e41d797d24ef32c2dcc3f793f0e8a2f0e4af20f5823a16793026c101c91f5b0d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1814-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b93f996868d472960271fdaeaa3ca46d192111af276b64a2763622cbca67bf31"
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
