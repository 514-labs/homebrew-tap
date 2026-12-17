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
  version "0.5.1922-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1922-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c175d4748e810139bc2a938a9c057f319e68d4670120e4f5dd0582e10cb100b7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1922-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "5bed870f187617fa29f90a718b2dae240d47fca8d4eb1ab6c566fef7508225ec"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1922-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8bc98daac90b0ca2dec6a51082542d6325325b44a20536d85c1cb58084ddc7aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1922-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "98a317133e5bb39d1f3680112d5f888924fa839db85f8a2433e770555ed133f7"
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
