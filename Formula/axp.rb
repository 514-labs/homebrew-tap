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
  version "0.5.1962-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1962-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5e7e025df4c9bff2db26ec9a3dac94c0a59e6f409601b70f6ce58cf5ecd1aa7f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1962-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c634ac2eceb05a901e12b97a33a60a05beb44e9fbe8d4967709327da1c894b53"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1962-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8000b0ac574bb248079781a3327e3dd2ef5e8dbbba956288d14c886219801c90"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1962-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c54a72e3016659ef077d4e8692f2167e23290460866a38bf7c85cc6d38b0fd73"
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
