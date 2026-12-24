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
  version "0.5.2007-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2007-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a4e9cd55c8d125d329a8247666aa896625c7060a74475a8508096883467c68d0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2007-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2a620a53da8b93b54a0584937c41c84acade1435e585c0fa741e5cbd7afbfed0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2007-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "09107c421a96a7d977ef0c0724ec9b470535283316f8b047c71e9420e19e0a05"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2007-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "80499ee49a88833b704056126340e24952260a9dd0ba7cf65c476e625200e4ee"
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
