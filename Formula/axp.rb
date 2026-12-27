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
  version "0.5.2033-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2033-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "60c4511e82831f6ad2242272e516d193f84beb6ea2daab790ac9a6b5f91e7d5c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2033-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1cbce697b5f3504ba99b0cd0f8d201b7870b5e4127ec150cb51c09fd524c39df"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2033-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "927caacb0b106dd7901b548d6b54d3076247aad8dd2660566559bbbefa76e326"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2033-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bd0e78ca88b40e62ab2fa493586056a6a9edbe28a93475189bc7def95bb22425"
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
