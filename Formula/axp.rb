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
  version "0.5.1903-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1903-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5da04fbbfdc88cbe1896460cc60f310d501ec5cd5eb7fea496b98f4994f7f8b9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1903-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "68ec2d8bcbcda070dc21a23308c6cac5fb232a5e7b6da0bb75a13ff688d40984"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1903-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6fe6ee4a51fab1abb7ef67f84eeaaa98067f8bb67aaf51db85448fb89496d809"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1903-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d6eb7d134dba4735f66760b700dfce228130f6725f09ceb95cea9f3c34919468"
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
