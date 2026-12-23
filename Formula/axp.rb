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
  version "0.5.1981-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1981-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ae175be77b1589da20f1a72a9ce2e90cafa18a7dca1956c8354c6c188eed685c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1981-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3ba15faab496e1ebf92ec45c06a1224588fb93d5b06732f6c1519aa7ad97b7bc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1981-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "42d1caf155f1263568d0407ffe64c8737aaf815d7923565bdc2415c2aa84d8d4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1981-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5635dc0981945c126a51dbbde5c3386bbe0906ca4973514aca8dbbe911a0e8e7"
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
