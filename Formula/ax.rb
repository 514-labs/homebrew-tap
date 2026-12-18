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
  version "0.5.1938-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1938-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e68cb310ce47cdfde34d264f8e587d48060f427ae89c42444362471d314d6aab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1938-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7c744828777ebf04940ac541d8035b9d8d20fbb22caf72d053e99a553ec54ee4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1938-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "528cd01135f2af9bd4ddf4ce5f301700e981ad1a5679ef5c0721f756bcbc9c0e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1938-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6ec5447d27384ef5fc0491a1195e31d95419e7f2e17fe6c8fa6bf78f8f23bc79"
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
