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
  version "0.5.1902-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1902-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5b0f5074709aa6f0fea7b8b5ac5adb7974dedb5d803501d1ca1f10caf79d9fa0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1902-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8d93e52e66b1b59b9b3a8ba55c911b0029f3350c039bd021e9549eeeda370d8b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1902-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ba99517e67a93fc9abfad51c14a3d7d1fae4131cfb5b630fd921cdb8298f6c1b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1902-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f015525f53cefcaf537da60ba16ecc2c3defa31d4b3bb278ebfd99e306ec26ee"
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
