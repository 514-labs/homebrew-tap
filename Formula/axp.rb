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
  version "0.5.1884-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1884-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "736ccacecac73f1025759f129e8b220137b9644bf360a041ff01ed7a54dde103"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1884-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "25f686e179be8125bc448d126259a8f79071e43861ea92e1ace955f7d150c44e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1884-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e498fd35db6fb98975060f77b41d2d6383ff51d3a5cb418dca73e04feca0c4ae"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1884-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "60773ed32d75f2509f88cee4ec4e8d741fd3433d7996be5fa93ef796b3c1a786"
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
