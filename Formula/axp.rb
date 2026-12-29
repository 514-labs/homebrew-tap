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
  version "0.5.2068-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2068-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3c969605c24d6af14402bda5461d7734c691d8eb4ba932631a1ae6905121cd92"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2068-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "81c4c2c3b6a1faf0d186891d365ec88fe7f5135b0165e3054db1e7b901c1179a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2068-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7b71045bb91dcc71c64a34c42a020763a7a6e1758f1ad226a7e667a50b297f2e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2068-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0bf3aed7248ed5a59ec6f2b298e340fc02295a41b1b4a640e389b96c5a19e306"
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
