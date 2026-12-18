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
  version "0.5.1937-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1937-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0b5dded409ad1ce112c5a51f18cf52567961e82e80d6692ad439ea1aed3fabf2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1937-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ea41429a0855229acf5f6a71a2a1f6003e75e04bfe1f91468e2163492be0946b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1937-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ef7dca94ce2f65a142f28d85fa8afbb577bb281f242627d952772a3bf676ea39"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1937-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "047825e1485605998f8cdfdd228947147dec93e53fc46623060706ef0492b603"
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
