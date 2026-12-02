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
  version "0.5.1817-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1817-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a6c43de05e16ad5fc6945628b36061ae905fc68a780f26f86208683b3e66bc93"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1817-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "05e300a4dc566e2a9a4673c708805391b0a87fd7c42b7d17d094ed88de3b22a9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1817-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bf72efae1c8d9e9ed138c9fe5f46aa7bd1bae85e35abe1fb9d384cbd1bdbfaf0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1817-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2dc7d41b4f3af1fa98ad596705275556376cae2e1b2037af334bcb4ba3fab53b"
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
