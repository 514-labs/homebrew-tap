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
  version "0.5.2056-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2056-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "f24f57a87a0859f2500efa0c22a06ae40b2daa31c2d11c17f9cb0fcd6483f656"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2056-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1d93f773bfe8a868e47e8bb4482ff7ce1e25a7a899b89c9d88b69b40c62ca40b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2056-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a9970210a7db82c5d8fa6145f0c622da2d0fbfe822e560a26a034beaa109e75c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2056-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0b27fde7009bbdbdb6907e4a3c5ac64a314fcd572c1f9e5133195e40cf62b7d6"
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
