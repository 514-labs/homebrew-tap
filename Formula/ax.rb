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
  version "0.5.2027-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2027-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "cbe86bfe03aa13dd62c5ecbb8210abe51553e7398ca0a90f282d46ae71e73d27"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2027-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3d3551434b1e60849472500c6001e58faf4d17bf3724cc625d273fe2f093f171"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2027-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f4f95e31a8ccdf6759bdb8bdb54992f0d6a3e99a8c4fd2adf41276109f0d091b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2027-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dabe32ca71e63cf3a75791090bcce3dbb9f39a48b411035b6fb388d381b918db"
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
