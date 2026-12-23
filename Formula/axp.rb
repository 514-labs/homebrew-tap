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
  version "0.5.1993-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1993-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "987491f17bdbeb278df5d0fab91732c096a95d27120e3c9445efdab227f22091"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1993-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "12de781f24009fbd09f24f87679e519ec7700c5d9c4a1aa051c4c69592d74086"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1993-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4b437bb880bdb13aeba8c6cf680769fed7f26861c24a6b19b1e17c01e86f1923"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1993-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f61eac1105340f413c15e822cbb2c35cdf32990bffc9ec176531c63647dcda8a"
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
