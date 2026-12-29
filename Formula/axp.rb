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
  version "0.5.2072-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2072-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "498877a8c978948a8a83b623e5fbbdf77d67837080cfe083a7c921b45f55b6ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2072-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6bee244093fd20ae70d94335cc8e91c7917dfd5f8f0b71006cfbea4b90bfa1fa"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2072-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b2728b53c1bfc66310e7185393813ccb1e461b4755f44e3a74d4488862b2f4ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2072-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "62cd28d178f644d962fe59db809208123536a1ee78c1a1d57c17aff2776c757a"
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
