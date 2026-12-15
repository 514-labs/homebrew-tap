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
  version "0.5.1882-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1882-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "24456b36f4d7bf7c931a20bd8acae57dc1d35ce0a446bbd8d595cd1d96898a3f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1882-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "afba3c03b6124f8106d196e79af47caa2fe24e8ba8490068d986522cf50ce925"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1882-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "11756592a18b17437caf6b55292ce3ddb51c80ab3ba0ed671e95d4c3b396067a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1882-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f887bdc2a7a504d2572160713f9d09062b2f376dd9d9d202872cb42cdb2b4907"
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
