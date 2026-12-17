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
  version "0.5.1913-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1913-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "038cb63826b836c37c2057fb5ffed45dd6a6c9dcf4cbaf7a16eeca4d10042fbb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1913-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f0484609f446dcb0e7c5db020e9ee90d1a0c2a1c3aa84a5133ad3d053115a992"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1913-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8aea9f275dba9ebefed338c811d1fbf7ff76f7c9f59c9438660ec5a8a85636e2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1913-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9faf00ea93691d30479a1cae4ab20570e456c28efe2fe0336115709f27425f12"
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
