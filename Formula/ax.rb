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
  version "0.5.2053-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2053-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3c388a833f843ed5aebe029715506d81d8d7d6711d459a729537909f04c99f35"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2053-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "11a3041610d9b210c5754d72eb2132eee7ad860bd5b049f00e03b279a41aab5f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2053-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7bcae32a3282e831a4ac235084daa6236c734a83ec2362480ea8eac829115d54"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2053-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "eb85fd40f5abfe72e77aa852c337eda1779b5412a3618e5e635805c2ba3afaa0"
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
