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
  version "0.5.1819-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1819-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8317d272b1f987a507e87743b923072e22bfd493482e84e37938b47027f5b910"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1819-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6e9f90cb47305f4c4f02dc911dcb3c2af9734c16ac25ad3f5225ef1dc6531d0f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1819-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e1b3224fe6e5b48207735761c3d12a92f2efa7275c7c3d3031ece5dcfb77155b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1819-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "80ef79b70c4e20d69839f4171fe2998b6eb51b00b9e192ace0b7af4ea0c2643c"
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
