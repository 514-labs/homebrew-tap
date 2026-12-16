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
  version "0.5.1893-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1893-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "89577c185b33e68f2714b0115b2f2a4036d67c16239383e96d0bc6caa96cf459"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1893-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1961d5a757fc75f0c04c9ac43ae0c49227f69bbb2d0470ee7c3ad6233a08c886"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1893-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4939fda1f24e2125b4db1fe819894234bd4cdd2d43feb8d780d725a7e03cd26c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1893-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "03fc8aa3db56ab83c26a11513b7bd0d083c98035dcf3f08fb2500135b75043cb"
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
