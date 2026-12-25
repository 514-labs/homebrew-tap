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
  version "0.5.2016-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2016-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ea26413d6a688cd4a4db3d202fb7ddb264fa65f95cfdc5a6ec8d88247d70a030"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2016-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6ae9ac974b3922beb3bdcf870364eb156dbdacb9efbc1e219882da7aa30a0cc7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2016-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2e57269c63f29f987a32cd0fb3c03b67ba0c654d9fe460a92fc742f33503568d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2016-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "018964d4c801da4e60aa14ccdcde0a7f13167d19854083449ab93b15318e0567"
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
