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
  version "0.5.1987-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1987-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8bd0840a493d3bbd35d0105c441eff5783727bf033a9f311bbf004fed96a7d84"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1987-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "20918b09bf72c3db99e6145284e47e9e616dce2202f95aba8fc31db5148b3aae"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1987-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "12889c8c0dd5c2b42e7c25ce4baa6face7481f107c8b81b960b7b807c2381e25"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1987-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9e5bf6a3af6e9c2002c1f5db6404496f6a40d3cb2e89a9e7d2f32395eb7737dd"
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
