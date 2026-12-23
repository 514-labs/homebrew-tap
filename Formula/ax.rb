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
  version "0.5.1978-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1978-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c919b0ee4aaf7c7254c1ef409cd4bb33a7db2b6f6705deec34491b480a02f7d9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1978-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "64c55182bf0be901f35e1472bd6d07c742b23b19af3259056f72c17a9ec45e7e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1978-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8317f7fe9045817f0cc980bbfe5f8cbf27be0c240ffc3662df06b3f7f30da528"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1978-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "73b35b2c27e52f7e57ec5d9eafe806924887536be7e868e6c70167fff05c0064"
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
