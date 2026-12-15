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
  version "0.5.1880-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1880-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d31ccd126b8e5fce038542460d824753811a268b841f87bb4ebeb06a35f73394"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1880-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0409e28e88cf23871546b01c7884a59c2bf7940925a9cba4227415b77c0b4b6d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1880-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f53b1929ef917ae1269f4d8f08967ad64bbfbe4cb79ed9e2fabbfeb10e8c46f3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1880-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bd4761e8126568eebbba28dc58e92d49b1d44db59d146ec0a23516c79ad1923e"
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
