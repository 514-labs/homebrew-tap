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
  version "0.5.2043-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2043-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "24822e0f9752b860b662fff29c2c9b528464b3c7395ce9b2ca5b48c045484799"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2043-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "34b1b1eacd457e1383ffa6db3923824c78ffca24d9b8aeb95b905da8043e985d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2043-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "209d7290fbd8096de1e4f9e34d0a4ae52b76fe12e15bef21cc5b201280a34ae7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2043-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "554ef2061ce40b7c0ee383bdc300fe47024c29c89a1cba6608eddb3557258d4a"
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
