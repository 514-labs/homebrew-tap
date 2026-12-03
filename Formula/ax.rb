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
  version "0.5.1828-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1828-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2a8e6f3e87ac8f85e49c4a5da0053eead1e5b5f79f2eb763b74f97a4f689b40e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1828-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "de03d62811f1248e2be7e15db510b1d810dba1fd92ae7c0e04da742372863196"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1828-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7da3c9e7bcc720e157f8aa636b9878776225740d928b6699a30adc92d49b70a6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1828-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f7a2196cb73add7103c6b9372d10cb6d760e36be38a7e1f8b6648a62d542e778"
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
