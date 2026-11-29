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
  version "0.5.1807-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1807-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2f286e8a0970ed6a207064dbd6cd5372d78a8322f56a6e609c1977c8a8059e8c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1807-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "de1fdab55632dd206fa61500016a21392b8bfc0b17292fa8617db288ee2c548f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1807-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "832ab3e92624d36be13e3ce8429ad19183e09bab8ee3b5b9d4d7992954e276a8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1807-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b5c9d11455907e04825c22251ecf8524fe921ebd189dbcd2d6cd0b10bf8b47cb"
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
