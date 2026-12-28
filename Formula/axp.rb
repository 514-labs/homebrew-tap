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
  version "0.5.2042-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2042-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "87ec0a775d0c9707bcc5a8ed8cfd54e5aa821c06a671aa241c070a00bec16787"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2042-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b622fe707d8bc86abbe759d4bf3a66e4262a98ea39de8b9c7cab769bd28e8711"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2042-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c8b88e6f37295230053a1aa52a4f2bbf77209777a0c604f311aee5a2c2474b64"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2042-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4849c7cecb7a9db308ca328652bda5450b7f3e0273aae7eee89116f2d2af123b"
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
