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
  version "0.5.2036-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2036-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5669437c84b5ecbfc2102d6803caf6a280bfbd9dd1e9482333a6389945f098b7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2036-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "31ec28a995036f807b5c1270ccff2d8cdff94fb021bb297e05ceb43642746c9d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2036-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "22697ff26ffb08f15e927e4fd83d8c01b12960599d651c1e9e2ba6025a1bf530"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2036-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0a2db79b5e1bf2433dbbe8c1dedb5771c12d0e773c144dcf545dd659be8a4916"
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
