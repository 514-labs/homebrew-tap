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
  version "0.5.1972-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1972-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "52a4e7981d665a1cc5549faa8777134a2ecde2259a0c1bf34d257a093cee5848"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1972-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7fc7493991ba118e2befe007a1bc7f05223e579b4cfd19406ac33f88528239a1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1972-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "45fee427975309cd49063aecc8a138e100d96e793c31e4a8e249a27911fe226d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1972-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "99105b590e21dbe0cd2ecd853f1cd7f07f213ca41d3b04ce7c56934e7f39fa63"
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
