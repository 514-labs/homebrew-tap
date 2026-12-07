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
  version "0.5.1838-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1838-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "730898fc4d004b5db0083cfeef07c40dc2dbaf74c62790e2a794e2daf203d02d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1838-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "bc80c4ff75248ae84442a5c0a896e28678f052990101e611743e69d44009307c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1838-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f907a261d630d44e85bb7738123dc8e9e847792ab059e9abdf30d9d1902324f4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1838-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0e92d4403b4d312804e60f74d96caaf99afc42a0c88f5a1b5783f4964ff3bd21"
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
