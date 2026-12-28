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
  version "0.5.2050-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2050-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6b4d81bef7a8552e7fe97cb701e7f3a01cc6da4ed5921e11903ff08b50dfdde5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2050-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "95baa227b25ac6bc4b454343060a8ab7bc173b8ae7ce4efa6a3804b9fe96279b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2050-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4e25135a0be55050b188449133676f130ecd49bbfb89c36de163db76f5ca4e8c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2050-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0e7cc6660f53ebae127ce1325b6919f8a043071f5270e65ab286cc16dcecbb8b"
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
