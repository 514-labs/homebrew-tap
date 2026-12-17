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
  version "0.5.1911-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1911-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b05600184ee3b7111daf81867208edb5aa7d0834796158306a0bcf3d781c1085"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1911-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "e7f0a54eaee577846ffaa9d6ee54d665c6be9e3bd153332563506d04ad7d2d38"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1911-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5a9b80d4592e1527df682be8f997c5919c5ee4a50149f80be296125c5e33e82c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1911-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bb76b6732883278b4a765e3cc00d5998a714daeb9b323a671b82625b65e75a35"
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
