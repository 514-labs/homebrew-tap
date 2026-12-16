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
  version "0.5.1894-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1894-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8f5c18f82a3f4467793b7de7c24d95401c046ea2a7f82666a42304bbd0e488b0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1894-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d9156da7c385dcc60420b57314177ab0168945616c55c7300545356126d35420"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1894-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6143ecce94a20d42997db59394865b93b4fcb00a03e028f331e70bd63ed001a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1894-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "747e411a557524133611834dc3ac280569db661ebe3d0fad6c3475455a368f77"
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
