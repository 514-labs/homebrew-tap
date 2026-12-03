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
  version "0.5.1829-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1829-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3bb73d1605844b9941e35a44cd2433cb0218478303dfc3c401eeb5deba9ecbbc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1829-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "746a8057894b9aa2be0e0da2ae4c687b8e602ee44ac04543eee72c9f6994ff68"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1829-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "63ea16fe7b04172d75cd049861830dda9f18e938eb6f70ac31058db3a8d24143"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1829-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9de0213d36d82ab1c109bafaebf0bcd91a7922a66a1b1cf5c4e2157e774731c0"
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
