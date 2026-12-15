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
  version "0.5.1890-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1890-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "dd2f7f9eb7f5859f7f1bd9962538b8f558852525baa8c00b851a486ac0927e8d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1890-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5e35afc963e90fb6d6c97179c5cc5924e328aa9e59916873f120896d84e16311"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1890-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b6eccd380d6d3929131a28df896f4d20401ba3b6899af8e9bf8f9807f2df2745"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1890-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dcc39ca445fa927782c5930f2618a02f7451f898e152ff0d1e9bd9c38130040e"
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
