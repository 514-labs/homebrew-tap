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
  version "0.5.1810-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1810-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "444541392c0ad3cf3239af5b5d823594604087368fdaa21f2ee677e5fdbf23aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1810-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ba0b2e3b4c54078a2d9c421b0175fa5024c648cee842634ae68415adcbcb7cda"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1810-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f7ecb36df71ac820dfa4675a98794cfabc323916e2222b1e988545590e587304"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1810-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e8505ad2795f8ceb1048980ee8a0cd2749440cdb2d14b0820bc3133571289077"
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
