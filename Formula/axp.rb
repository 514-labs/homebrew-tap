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
  version "0.5.1843-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1843-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a3a4e65291c7cf4bb0102ae651ff66a3a8d49400a281d5edf30b06ad39838f34"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1843-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "465bbba945f07859a692453abaca8088230c28c875195c770a760bfa4f2a0404"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1843-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0f4441462634c9132dd227a1c4c0d721867e5c5b3244bebb7e26d874cb4b0def"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1843-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "27d211c5c89aa7e958ec3f1e61e8273f0e3d4da1923eff73a789e37510223d90"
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
