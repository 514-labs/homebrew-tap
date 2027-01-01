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
  version "0.5.2083-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2083-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a134a8e97df277b26cad218dcfb1499f4cae040d18e672524e898c3dbdeb4462"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2083-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f18236a271f397547840036bc9bea299a26e1f3a6065cfc6b1fcd978a60f072a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2083-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "346618ae94fbbe33fb1a7bfec4df048701beee5150b39193bae724a65eadf33f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2083-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ed36851ebbe7830a1a2e4782dddb3af513710313857378bc57edd28cd849e96c"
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
