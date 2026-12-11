# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1862-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1862-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "07d664e326e4beed4bca1d66eca5ee84f35f6a755c4bbce1b2891a3269162d17"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1862-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a9a0370fb7fda29fe5d29088ba801c064e8686563cd6fbf74d1be68bb8d0d361"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1862-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "502dd1e7bbba5dd77e2b81ecfaba0c4c3f788ebeb8194ce531abc8e01a70f3d1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1862-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "56b10bba133c797ba84261f329b23b33816b50504c479cdd95cfcf88b6ff10da"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
