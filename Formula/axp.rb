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
  version "0.5.2041-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2041-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "f20588174621bceec7ff9f5952fc33aa160a531dcce050159788f0e15bdc3a24"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2041-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "02158cf6f07231f82b24f69cc19a8e17fe42cb00faba86a6eb023906de985719"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2041-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "92c63c98c35074988119d82a12a35e6ea37a421eb221f3c2d02aab68634a1185"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2041-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "62c3ea6cc3240926109a1f55dd00a2bfa19fa42ffbdbcc89fc8cc778c4621aaa"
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
