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
  version "0.5.1880-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1880-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ed9239ae7b12fb2d9b2d995212648f09977a71e1e1452c887c635fd4b0fa9047"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1880-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2235fa1eedbd6aa3fb159d8e29ab4a7cdcdd4c7524693ad5e974e105ff44e220"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1880-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8d591ca3f0fa58d140461c216f5f182e0c0ee3e0921f60643aa34cac2faf102f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1880-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e25f2d602f672080abe04c74a50920c367bf7a378a90f35bcfa0c35dd0ff0c44"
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
