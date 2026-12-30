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
  version "0.5.2074-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2074-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3d5b5da5a032595d03a1d25f0bbbf0dc8b1067a1bb76f31f8fcd8388debd948a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2074-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4ef7ab832d04e957d6da47d218947bc98a968686c09a2cb7f1cba1d390f3f267"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2074-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c0ce5421a3f84eb3d9668cc790b7cad9de5d155be120a6f786ec5678c4340db9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2074-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "728b01fb94e9a043c8c39d37562f142b1df27b9a71651e4a56d91ef5c61a5a77"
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
