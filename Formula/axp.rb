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
  version "0.5.1969-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1969-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "35dbe21d4de6d53dc344ffad76445530dc3791de4d3f31d8b0315ea7924b2c41"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1969-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cfc8a54223b52ac86762980f2df9e3130715d8b65d07a2f563332e3cf9c279bf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1969-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9290eed0f9a85e69cebeda65f41078e734bc735ae44b0e5fb2191468e7aa91c7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1969-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2a851fdd982243d19d600bda402aa03ae2b7fe24868d804c5df8f972e8211413"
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
