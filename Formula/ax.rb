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
  version "0.5.1829-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1829-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ffc1fdbac377bdddb845fe16a2696194117b3e5af28378c669eef9611af6fa47"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1829-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8bb28c4eb9e8a47a2baa3c0d591607d5e8f9e3ee7b1b3220cb0ead1b31847ec3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1829-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c2acedc77016ff23cf8519c4c23be58abae9fd01f2ab54e138af7a6d05c16dd2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1829-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "14d61494e030c1e6d615ea10b8f6b73e3f8f1de57eb5770362b9479ebe84f5c3"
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
