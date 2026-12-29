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
  version "0.5.2061-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2061-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3fe3b2fd55d49880c2d6b87d2a553a072c53a2adba0811a49780a13ead0f16b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2061-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5f813ff999e427433fc0dd1a69845d6ab698b1e8b40a04693288a3c14ecaed86"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2061-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "37e5740940b8afecf08501406b2e265ddcdec355ffcb1f9634c228d7761d02c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2061-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9cc10ec3df1876454ac670cfd6b8b6b00d4fcf70f7301136b3ab51a0df379ee3"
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
