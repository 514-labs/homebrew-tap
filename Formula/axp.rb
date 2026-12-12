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
  version "0.5.1870-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1870-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "79ae68e11e2d4b6d45c7708cb356b64c0178e62709f603092f8c9c6ee2ecdc72"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1870-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "8242a864e074fc06435dcba380ce149d5855d7056b59587b13981384bfa17e19"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1870-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "86c41ff913c018e3e5df9fcad95b362270deaa3010fe299836068b2b970aca15"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1870-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0991d2a2b1c185b36a837d8c4aa3f15ce9e141d3f3c461f464d06e45427589ef"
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
