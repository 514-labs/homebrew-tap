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
  version "0.5.1815-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1815-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1d31beebf02a611304d5c0c5d9f7534804da9564fbe798f9ccaeeb36763994d9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1815-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c67debaa203aea9303b1dfab3a1362ec6dc0b0c003c9bb2b92bd3f07f022692f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1815-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "353740ffd1be15abc627f8416d0f36297a5e23bf2fc3456f2d91e4bdd2f2185f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1815-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b5fbacce161afae48889b40af3bc11c31dda7c2d69d9bfef8282529876cb7164"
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
