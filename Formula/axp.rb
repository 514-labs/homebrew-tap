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
  version "0.5.1949-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1949-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8dea11cf7972ff50217a587f506151b0910ffec2c646d848e53912f9ad58e7f4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1949-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fcdad77faf5dda561bc8d35b116bef8dde2e57fb5e676e2758a8b145f77da709"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1949-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9dee687e83d328edc485ebea96cf2d67b8ac3c6633cf35274f78abd48522338d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1949-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fd48ffc228157cb5b38d145d1573549ed2efd3538e5bac30f244e5630ddbe98f"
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
