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
  version "0.5.1837-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1837-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6feeb54233323e9cc097770f66761c15fb419c83c8941217f0cc4690cc6abcab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1837-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6467f4d39e994585302b5dbf6346c454c2e9a1c2622de53b8f3c57377ceaf7c5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1837-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b3f4e01248e325ce9c8b93dfc551aabaf190e4e5ff2fa99f0cb564ce82182539"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1837-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "776d61e73f014d5190da316cb9679d9ddf1ffba772de3cb0f291681207efc1ac"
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
