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
  version "0.5.2077-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2077-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "954d3932db38488b2938d12579808c3829f48620da6e79faf66e445413f6c163"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2077-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "8424ab93130bcaa09959896483cc75dc6eaf2e98cea296c4f648bbacd3bbb347"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2077-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "59f1cde94afc480475ff81a1a98ef4b9d3652493da6d0d95a350b08201608429"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2077-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f3912940c8efe82b7dbe58797441723acd8ac62cd1d341cc7f3f51c27ea748af"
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
