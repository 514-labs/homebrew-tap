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
  version "0.5.1988-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1988-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "242952eb568b662705dd5f5bb43fc586ca0642464eed3e6b3b6ac95494922fcc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1988-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "bf0a24a2ae3000719c65260556515ae83887a40a330ad24dd225ee1b4df0226d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1988-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "262460fb1ffaff8574399c7594ef1757308d4a0e7d6653fe7e7635e90238479d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1988-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "77c0bc488cb7768db827fe0395bea2b81c72e8434bda22514f21c1a8cddd486f"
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
