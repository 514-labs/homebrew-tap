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
  version "0.5.1921-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1921-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "bd54bfbae131a9eedb1e09557b10a48cc2db71276d1b2cc7b4cb8e685f6c7919"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1921-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b6d30a7d71486f96850ae8027d608f8031bac1c891977554bc31e48802e76bc9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1921-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "746114ae29258b1521934941de74d9e022079d13110dad66f736a5e37133cbc6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1921-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "016f616d153be8dc8762714113dcf308ac85dcf3ca8f327189f2ec728a5f887a"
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
