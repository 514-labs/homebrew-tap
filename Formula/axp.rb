# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1896-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1896-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a213129c59838b3547ceb9335931d2582332ff895ba2bc1d94c319c56999671b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1896-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "382507f691c9cef5ced5d06960903baa3d8ac30d6f3d4d9994c3ec2b55645589"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1896-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "68e8217171ac23265aaa3aaaf57bef536ce14e4892e3359b113e5d8a5bad136d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1896-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f2c9b5604729d08818641e2efd7907023341993c88655e6ad0b368f54fbedaf5"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
