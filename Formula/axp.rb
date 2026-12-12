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
  version "0.5.1866-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1866-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9b73a6f65d9cf5c6b4fdcc729fa99c5ece6c5f894257a003b3b68cc3629fde81"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1866-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d8be12d20405fdf53d17332ce4ba6f6d8be99ab23ad85bbae57126c490f37c0d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1866-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0edb651081c264506e7a4da045f1ceef63d9c32882f6666b5b4e71f89a02ff26"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1866-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "42441645f1d5b2b64c483e3ae49d51f14feb206807e501ea93daa4b019f7854d"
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
