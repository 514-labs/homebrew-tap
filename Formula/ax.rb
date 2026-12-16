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
  version "0.5.1897-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1897-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a0c93d523638c453a6868ab83b1109465b16c02eb8928b7efcf749895e190d25"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1897-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8626b38c49e54d6e7d1f7cb686a93cfee5730ef773201cfaf2be85713024554a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1897-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d0cf452e28ec7d0015421b96a66e78bb2c906b93f08ff0dc8f01d27da1baab98"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1897-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "556c3b02f857074ff72d771620f9c1c5abcf683d0230c0ec19586327778f8611"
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
