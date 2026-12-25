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
  version "0.5.2014-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2014-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "781bb734166214bbd69a21aaf8d40d2dc6e47ef91a85c8fef7b3e82f455cd6d7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2014-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "661be42873b85a710ac40b732301d8f7c12a44c087ad2f06d9b712bd04b52f70"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2014-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "98896ebbb512c84d5d4a847c59ca65e28f82d7e72cbb2f6b5c837dbc0e856825"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2014-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "62f1206ac40b3aa51a654ce4e9883b072fd73770e375ed1bc451e84285fe922b"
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
