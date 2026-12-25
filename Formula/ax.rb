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
  version "0.5.2020-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2020-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1eb57095e0555ae0c2ea7f68f3ea218c9d33fb5ca62399a23a65fa60738e480b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2020-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3a4be6f343a0266ae818a2f46c959142d3757d02759b474556724ace4c16596a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2020-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "565604535db56828333cad8668792dbb2fcc9b21bab8bab7b2adca694bde826f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2020-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c6e689341d1e763bb850e9f17b50bb43174a83cbbcff859e958c5cc8e424379c"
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
