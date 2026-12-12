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
  version "0.5.1873-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1873-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1b22c15ab429ecb140ca28feb6e81c38d697ea965baa0df3d232d33c215da5ab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1873-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a6b87f574af40053e15d2f5248315e4f29dee0b658b95217d9084ddaee0f0efc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1873-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "419f218210e316983e8589e22d61a734162fee99de6771e5a5dab36caea79da5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1873-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5cac876f178c67ab5b19d9e72bc34b116b162876ac544f66100dd233a2886632"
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
