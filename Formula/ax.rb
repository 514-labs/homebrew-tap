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
  version "0.5.2026-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2026-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "bf0bc7baaae0407af1f944fcaa0d56a4a6d0f2a54d53c4723e5a6414ae576230"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2026-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3f5795e071bd23a1285a9dc0ffb41d476dbfec2549206fae3b831c82608e4a1f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2026-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1a105c6592b9274c697db67852253f55c1adcc03c084d30300233369fd86bee0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2026-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "12df3dbf0b2430ac795f64ac197935e059e1aaf0e4c9d2bb13398217d65d0ac3"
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
