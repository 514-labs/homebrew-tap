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
  version "0.5.2056-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2056-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "25b645b813bd93b74463d76305b94804f012fc53b2a6b45f72ba8641e3d7cd08"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2056-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8be5931d3acf39508ac1f760bb1e8910cb387e52761594029f54932be0961754"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2056-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8ca62878a2fbff7598a2a005f452728869e92ce89b45a8c3d33c2bb930d013ab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2056-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cc83897a2ddd3c491dd5819cf5f098f2aadd9c543b8738211abb0fb4504a7bb8"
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
