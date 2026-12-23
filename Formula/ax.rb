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
  version "0.5.1981-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1981-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "413e36432b865844cb518ce9d30f49eb52558a31b4e7b8e9ca36a5717a00e336"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1981-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6143ca084fe219af4656cec7e2345b79286fa4ca8e5c0a0434b71152a2c64198"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1981-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d4f243d87db8c9512fda7ac160b4493307d4c86e2db4e2fa27c7a5165501d91e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1981-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9a2bfc8f3e3480c08cc81db24a75645ba3e7e92b66a322a1ba994ec8d0d6ff69"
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
