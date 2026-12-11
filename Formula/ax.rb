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
  version "0.5.1858-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1858-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "aa582b749ee65f3894d0b6a936a47e7e1707e09e1232833c7ec6a3da46e061cc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1858-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f62153df818651eea8aa2785cd6a55408a95a0f0e4f2561c6c126b3912b96e38"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1858-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dd6df6c1704057cd20644d15cbf9b07cb320c2594655413a0b1b8263395c681b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1858-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e751411eeeebf8f4f4868afc53c330cd016bd51badb2e6522826f58494c7349b"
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
