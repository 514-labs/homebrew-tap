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
  version "0.5.2084-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2084-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5c50d7842def720b95d8a96a910f5cffaa45f9a37c4062b4400506d02474736a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2084-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3f070e8f49e0c33a493b895c4112d395835be8f72cdb91eb01da24bc050b6113"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2084-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2abaca06f106438105294e09b268ec6fc8ec33e7a18c0994dade912b6f7d7a53"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2084-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4b6a3c68c9b654bd892e262f26ea027d164bf929e59b13c0c232ab9d514a90ba"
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
