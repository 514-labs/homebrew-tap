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
  version "0.5.1907-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1907-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "35b2b93a3e8f1151f248b66b2da686d33d784ab172502d510c06255bf267186a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1907-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2cffadad93ca259eed9208b3630d3cb9b29e3ad7db658d473b0acdd34e8c44ee"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1907-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8eff65344d2288f39ed123db56dcc400ab15c384fa5d752d3c478a3fb785f585"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1907-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "632f6a9cb5e019cce7827ef6886ca86da12c83b5ed80b4c00c31601144a1d26e"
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
