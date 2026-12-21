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
  version "0.5.1953-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1953-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6f95522497b3605d431c6c4e3d0c5dc652343a5dd4f767d7a486951d8b7389ee"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1953-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a6a7d60c4d51ad44e157882243612f299beda61a14b4e7c02c9f379186ebbd03"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1953-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1ac1e22ff7a701a48e9bf15ee8ccb8f87d6961d3ab0ec147edab7edf441e3f91"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1953-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f5a2e969fd70e88ab9b717a5beed2a7126b1d2a5144c4cd963182a0e511daffe"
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
