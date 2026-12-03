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
  version "0.5.1824-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1824-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f4845a2d1f904077b01603be7e9b5a703671e6913297dec072b46a36f9a10954"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1824-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8926776298a2fc6b7aaaf08935cbe6428e551dc7a2cbd33ead81a08138a8593e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1824-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d67732fa0c632ce2f7a9d85449ce73b04c6166d09885c3c0ba64e0623a1937ac"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1824-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "47b8c85e6fcc790f90118d1d829ad07a2a384a5ea24ca9244d2e9b3591eeb72c"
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
