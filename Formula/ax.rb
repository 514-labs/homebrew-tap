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
  version "0.5.1821-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1821-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2389b57b783868b0a260dd5f5e1122fc9422d9c45c7d1801ed332821289f0141"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1821-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "70f5a1c9ccf0f08aed139145abec4bf27015d4c1fcd7da41afe0be8fcfa88e3b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1821-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d7a5bdf85326956ee9758e10ddb068f164440070085b7f2b232875d4ccf05581"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1821-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6be8f48688e5b04aad15c4b1066123447f11cb65c28f88ae2e8187037fcd21e3"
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
