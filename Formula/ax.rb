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
  version "0.5.1896-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1896-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "111a543feeb067b3c169382513fbb72b42a7380114edc743f73da48984fb120d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1896-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c0ad938f8493ff126425496ecb9dbf1ffa8d711dde4fd4066958afe711691b31"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1896-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bd5be108a87722c9a89a5e8551a4b7f8bc51efd55c8e817eba9f2aed9468a025"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1896-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ae902549cff7af35bf4f14ae90c47e3e91241124e0434473f06b2dc83cde8efe"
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
