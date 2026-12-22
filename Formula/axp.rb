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
  version "0.5.1960-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1960-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "40dd2457b8856adf5679556881e8e186f269a44287957f3db72da643dcfe2a6e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1960-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "48b80c0ee0db0dc2a32577953acbd656650b7744d9992400fe309b146e037f67"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1960-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c49facb6a83d360c762e989a91f51dcbb68c31bba2eba0a771aba26d20a42d9c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1960-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2d389eaba5d3a7da8c887272528f9f63f9df626f142c64cf431e9cc9d7f74143"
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
