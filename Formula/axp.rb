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
  version "0.5.2071-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2071-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "f89c8190ef4e0ba81208e213a06ded53f989d9bc7c3dc35d9e759f9920838071"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2071-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b23533211f8035aaad2e709f2958423820a124949d1db7f98f698c4ce379f7f9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2071-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ee0968020e481d6a50ab4738e6a46a471e36181992d6c9ea7e27ebb3a5a09f76"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2071-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f7d4278a35dff7728b2518b07c23693d505b7f584457b9007195528d142b7b32"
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
