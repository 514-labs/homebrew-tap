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
  version "0.5.1812-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1812-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "70fa9fc91f43041d8606bff00a9bb486a715fca0c4b70c11e397c9e07cbc1562"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1812-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "13c20a9247b509ba61679113f6725ebe973d78d77f1f305b4802d68cfefcfe90"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1812-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ba87e1c5aa36cd74b5238836e3fc3cb6b655dfd3ff30a5692912c271617c29fd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1812-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8f5ae885eba01d065ecb167344af931ee8b46fd7db1147322bed1852d26a3b68"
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
