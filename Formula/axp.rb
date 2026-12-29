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
  version "0.5.2067-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2067-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c02b27d69904cc0f84e31c287660a88487e8d1833511c061bc3726e6f337bd11"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2067-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6838376fb1642a26d902f6664a66334ea248761458d3458f652c2010d1537aad"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2067-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "db9a2282a481930cd4e054e8fc5b73f9b7a8193d9641c2a11d01a0b35d0fc57c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2067-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2204699de5c84ef526b183ca839bdad1605ab95613bc28fd49a954a409fcd1fb"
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
