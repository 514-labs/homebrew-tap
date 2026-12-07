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
  version "0.5.1841-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1841-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c35faf88fc2eaec0e558f157dfa324da5a66b2835c9d993b5ba74d6d670062f7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1841-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "27ed8cace92873e3ea088988f93e60457882b021536ef124a9abb6eb47771d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1841-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c3e76208545b748b264ec4c0f13db344a5ecf66bcc2213f944ff6c7c8d7abab8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1841-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "988015c262b512eb372c5e23a59de50365fe6f93c02a29b62d6024f5e9a3e2e2"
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
