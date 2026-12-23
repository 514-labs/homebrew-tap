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
  version "0.5.1992-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1992-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "82d95272ac127851c1978fc822f8debb44c1714438163cc56328121cb710d31b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1992-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e404389351efbaf681246a2a2e6916641d2c69e621d9a944f3602f2c7c3472e2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1992-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "aa2b10833520f1367f81512cfec0bcb0f89018e7f0d576a7b6ce4b3f4bf70ed2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1992-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1c2ecd1a3556d7721daaeb73bd29c417520d8fba1477f8a3391bf1cd7841968f"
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
