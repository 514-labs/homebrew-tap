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
  version "0.5.1980-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1980-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "48a9dce516f86316031e3732ab8aa7e77473092ab09c03e799783d821b0828d8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1980-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e7ef705521a0720dcba51ce7ef648084d5fdacaedbbbe8d5923732f182522e09"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1980-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f7da8e2a24af81da7341636d9ab4a926320538fdb9664181b2d16899099661cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1980-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "72d24bd1f976e7516842fbb382adb1dc6c0ca145ac060bebe58ce85495e39485"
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
