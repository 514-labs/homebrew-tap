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
  version "0.5.1806-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1806-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "764bef0780dcee46435426a54cbea08f77d7a3d0dd782f9a5633146b8ca33d07"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1806-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "07605bc3528090c2aa3df2dbb843c1e9ca1573e013fcd0960db472e1014c54e5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1806-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b3fcca400de93624b04b7005535df75548775d1d63fe770a8e620851378692d1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1806-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a4cf1458b7488b93f90dd87821ce4d8075421828b40b9ed69ac5eae32e103a54"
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
