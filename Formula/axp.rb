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
  version "0.5.1868-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1868-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "347c5cf9226e550c6a81fd83607d9ae6e255c195800d9dc5be7bbb98609b8521"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1868-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6958983f34ad1695a7430b3a84de14b45b95c6265bf8157ce06574ea0018fbde"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1868-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ffd68fe4b06ee6489362be58f2ce5af8662db1d89f7396f037bbab7f11df21cc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1868-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "67d8e45d0d25b6c399296cd89293d21b8b6acdee3d50a6049c9674e7158e983b"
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
