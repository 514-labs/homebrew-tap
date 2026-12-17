# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1925-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1925-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6c3cdc976e59f1a7f7ba903778d9d88a23b73450d9ab3b4fc53fbe155ab0a260"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1925-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "0745d73dca7df8fac662aa6bcce202c0c543ed360a76f328a25c8abf3078291e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1925-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "545f57c66c17e3f7821ea24a9cd4630981c2ad590758a91f19275439168fa9c0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1925-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c1307de5ce543252f711a4fe1d168687dc58335786b49bbf3ef140de1527a61a"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
