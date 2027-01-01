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
  version "0.5.2083-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2083-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d9431680b1e0ffbed1f282fa35001705f2fa87dc7255ba4c18f3b863adb960fd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2083-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ed52976adcd4a854c4216316bda424749b1d721f4eb51b061231caaeb1f02a1d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2083-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b7e42d84c7915b405537fcb9a3ae5aa599c317f57e1177c79c2159aedc7caf9a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2083-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9a7d5bf2e3bd5d4c7f8be0b24b9c9ee78ddebc2492ded52be2e5ffc2bc390587"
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
