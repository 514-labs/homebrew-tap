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
  version "0.5.2068-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2068-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "74e53dfe7266c6340614d833ef32f1efae0d1b489ba4d77fa7f516a793f64da8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2068-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4e5ce736517d294f07a847ddf35fabab7c6b8e6ce2c94a1123b2276c724193cc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2068-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4fd297d96f021a082e0ff0391ab24a0c20282e5e315ffb8b0d6846875e7f55cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2068-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9da97a7676924f3d89652682e73cfc5a508e4f28c67f06b3f7785f03e47add76"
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
