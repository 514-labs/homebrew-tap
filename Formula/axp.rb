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
  version "0.5.1861-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1861-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0232bb703f385b991dc62fd93d09dfc00c3efcb082466926291a35ee92fa4fe2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1861-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "becd6941dfd51394cf917398108d451bfd1c888a7c3b0a00c436c42deba51dc5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1861-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "173c17184cecd94d7a7a817da50a346231b6c9a19ca5c943f8b02a9bfb0ac1aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1861-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c1967a17317d83e3b7b373b90fca0f8a18d825c1f60f13d07c0734b1745294d7"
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
