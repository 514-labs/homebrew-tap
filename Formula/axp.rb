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
  version "0.5.2085-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2085-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1dd187b27d5c4734f1a0f31b501b064fda48d20b19389bb15997ca125b804c1b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2085-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "af823cb4edd20589d720fe91594a7e747a62673f70dd4d12d14b5219067bcb2c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2085-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9448ce1ac39ab85f77d3aafa2123c55cc9b8a4b2adf38a5b8d8c242e421cc507"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2085-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7af4c4c9eaa903c5a050680b6cce72418eae434f847a1dafeff32cb1b55b244f"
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
