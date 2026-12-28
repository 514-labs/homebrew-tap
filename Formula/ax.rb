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
  version "0.5.2050-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2050-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8bce073f95275b6406c10b2f34dee437e60844626e78694e3f2fa16591eb3c5f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2050-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "46b6a8e13f8043bf130d95da39017e58a4d4fcbab968fc9fe0bc1790f8cd677d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2050-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1ef38eb5c3d14e1468a42659c6bc89ce6df16a9cfd956d0a0d97f33e57e1860c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2050-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d241d4c27de79c84e9043f467c11f78d59f482504b309cb5176431221c0942c6"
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
