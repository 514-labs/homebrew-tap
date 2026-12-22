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
  version "0.5.1961-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1961-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "085bd21dbc98d317840de8ea1e10342d661861e39ece53edf1108eee7e2b6df3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1961-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1688ac31d83f3c46974330a34cec039103ca8a49ac4ed5ea82d1c09e153d06a6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1961-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "29f553553671b5e42e353b26f78c93e29131b709e7abebbeace2f68554755b25"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1961-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "860185cf9c92f69815b312fc95ac85e814aa883f70b80b31a96e2a17250d9a8e"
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
