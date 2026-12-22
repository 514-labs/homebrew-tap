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
  version "0.5.1970-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1970-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ce0c68b74a15e9cac307bf97fac3f24e4a198f28c3cdf180afe11cca2786747f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1970-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "77dbb73d4ad8a3cc462bf83b8e05df130c97c07120883270b4de7a10d276fc6d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1970-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1e0ca23cc0c2f651082c9f620026af82a4b73ca36a26939415a58889adaf7835"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1970-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8e5a10e906cc42ea14feeebb5a230fc3edda6f7cf4b18696db2bbe8792e07207"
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
