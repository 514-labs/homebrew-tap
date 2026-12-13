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
  version "0.5.1874-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1874-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "fb576d8e6d3d305ff7b6ca5e4f8c9fe71d04eb8fdbb4ef74a226cab2c6785b03"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1874-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c1ba897b14dde50e7442dbabf1df04bf307cc7fd1a98a39fc11791624b582bd3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1874-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9c1a49fb426af2d8906caf89ce61e558d0801f472370351b647c24d9943af703"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1874-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7cfd1cf3d7e70ab3832b8373b95101a4e0f6f413729ffd127bf2ee1172d0b1db"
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
