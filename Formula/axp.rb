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
  version "0.5.1824-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1824-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4f0ca56b21dc926d316cf440a8bc02479f1f1829c94f2d5912e21ee27d5a2354"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1824-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4465ee4be3be7255093c204ec012560b4b44131757f019227aeea2ac7cc70f05"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1824-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3f9afa32b12ed5abf217494af83181cd58c447d35bbecf76148ecd4ae49cb4a9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1824-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d61717080da61eba964f099215e0b1db1f7fdd02eed184e01f85b936f34b1089"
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
