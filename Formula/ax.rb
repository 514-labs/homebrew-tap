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
  version "0.5.2077-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2077-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "071737b74a49909685e1fd78fc2cb3116b40307f7dd4cbc5bd48140b9f8fa433"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2077-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e0ea24de29309565bc1c55a42121cbdae93dfb523329719860a75bf0853b2279"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2077-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "762a3eed949bdb29660d075184a3d36241307e8c7ce51b5b65c207f83a74cd9d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2077-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "db70844b397d3d47a314973c003e1767da8a302ed426b24b307ba36f0f0eb975"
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
