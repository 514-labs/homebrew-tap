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
  version "0.5.1973-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1973-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "30b9c18492c9f5fc3e62ffce2f6c1201a77d1c35afbaa4e7551ad3cae16e28c0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1973-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "29e6b6a7c58d80a48f31bbad82a1cbf5603281aaa696f2ff83f4c24ac6fcf096"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1973-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8c750043ffebf5aa2fba4af7765e09980de3d52e0441f5b6227affe554e6e86f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1973-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1a38c3b6bf4988220511c011af10ad00a2b63b5b51a5377ba7cda068f369da06"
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
