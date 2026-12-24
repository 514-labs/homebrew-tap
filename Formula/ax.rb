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
  version "0.5.1998-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1998-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fdb63a1118e87f45a7f7b83400eab8946ef70b6914bb1a5ba5da177311af5108"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1998-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2bcce17c5d166acca4fa1e4243b85417822a854232d350c4722c4cfabf17ffe5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1998-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3c96b01cbf47fb4de938326341be090dd8e402d11fbd84346a278a054618f1cf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1998-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b3d7f0eb86ef5c41d8718688f082925af8c4402e796a6b2e4eade1d5576a6e3f"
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
