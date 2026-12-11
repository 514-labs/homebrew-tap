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
  version "0.5.1853-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1853-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "39195f2ea2787f0abbd33c95b3ab39733b0dcc10815076b5c71010fff60adaf4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1853-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "facc6e216ff05af656c05a3ebffac69a3190e215712f507a1b704b65dc560705"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1853-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9257a748c2940f84048908a1e5b5703e6dca211152a338305d63910b69e31f4e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1853-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6de21350d4f72c0f54ea9c9cc22295a69646020f5383df905476f0f984ba93ab"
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
