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
  version "0.5.1893-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1893-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d33407e67cf49c12892d669758a3992a614cb3bec57bba5ff7e1e9846c1ca41f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1893-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3737a4f975203567990244aa20e4705513332f7eaf6ed4f4e916cdddf7e81629"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1893-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "aa56d64830696b2b947a8e48ccd667cb9379bed3f07f9a88c5300fc9c7755624"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1893-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b07a1d371b9484e1c8a4558772d7942c5373e89c0a273d95df21ca0d123316db"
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
