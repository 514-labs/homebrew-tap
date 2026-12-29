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
  version "0.5.2065-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2065-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "89b8820b210977c0d55e421706fffb339a3ca2f65d2ff4e3f415911ce64e85bf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2065-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d9de2ca0e1641e8eb55270804adb19d526c98182db8aaa6f50c5f584581bbb39"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2065-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5a41f80a5ef1c01d2a2940e957f83b34276ba21016870e2617bcd8a2449c484a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2065-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bc9c4f75927e0be50698f2ce39b8837bc73028591488b6c1bca04f72a26714d5"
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
