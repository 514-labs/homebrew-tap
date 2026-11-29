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
  version "0.5.1813-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1813-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b05c7a64958ae667f744a2ab5c598de053548ec715d97d383a21c81219c653c8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1813-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9b694d70e18202ff8339b448b75abe872b782c36b038a333b15a91eeb858cb25"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1813-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8220a52f214192265646f580d463da494cb85a137a03acf9621d23a99f69e031"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1813-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ed1996a82b5a3fa50c48d722f9bb59d77066cef4f62cf082a26bdda392e3229f"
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
