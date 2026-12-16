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
  version "0.5.1904-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1904-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "cedd0b4542a45dacb05bd6b8505694aeee765d9435513e02e75d487576290689"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1904-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "400b30cdf8ad7cfce5326be89ae5fa1295dc440a983b4453d86a1bd730556157"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1904-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e89fcd019bc66d2f30ff3099b1e08383d6c1cd8d1568cce681bb680194496549"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1904-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8c16413fde02fafdd6ad0aa805b0c2c3f80fef14081a12c3df614809aca57e36"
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
