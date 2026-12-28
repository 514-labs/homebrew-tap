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
  version "0.5.2046-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2046-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0bd4209c1b2b6ca3954504f4a00088e7df111c646dcfea4b75510d1e2d98414c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2046-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ffb00745c107a82dbb0896795f89b5d48e08bd2a4ed020e7828a50543d5a50ff"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2046-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0d0f539410a074646fee76f117c2a695ceae124f268bbc8e605dfc97404d3de7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2046-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6e0565e8c562aa9d69f819ab725dd17a729d9bf3caf6507c8c2e9a23ad1e7347"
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
