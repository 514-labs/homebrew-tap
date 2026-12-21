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
  version "0.5.1952-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1952-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "735fe8c08dec968368938c24be029ff1ce18d379297b82651f0b64793b6c2fc9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1952-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a36939d6910d8e2cf5932f84483c03932a2d95c594f3e83975e7b78a53cb981f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1952-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4dc975b420595d5cc46053a188f70c343e411770436589d4e710ecc2687c42fe"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1952-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7234087f25ec7a6df3fd29e7287a81abda354ab4f1922fce65d046b8878f5af7"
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
