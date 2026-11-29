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
  version "0.5.1807-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1807-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8608194b4696a0c10bd784bda4364992915e6b5df2fb8b7c7a190b7eda23d59a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1807-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2f9fb4933c490536bbb249e46f3335d413eaf3f4a6ebcefbc89d726c12b83405"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1807-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "dfc33500d5936b7f6bb21a884483998cba0c663fbab31cd608fa5106c148050c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1807-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "61a5e9c787f3c8f8df1dad389fa760c6fc896bbc14ed4e9b841248be03d77339"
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
