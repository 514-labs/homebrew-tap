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
  version "0.5.1869-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1869-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "14f9d0503fe019c29c8721dd3ffadfa3d02670995b94d3763667e355800f6e02"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1869-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "426da1831609e38e4e154d86145b21addd676ceaa4087998670696b9e6674b57"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1869-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9a1f917a2904cb934302a07a258c27567b383d29ee9f794c459ef78172a3d89f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1869-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "218780ff9dcc762ae86fa84fbcc7a07bd714f8fc0163d7d7a8cee13d4abbcb29"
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
