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
  version "0.5.1872-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1872-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "21eb6dca8e7e2b416fee6c244119ddb4f85ecc3e912e6f8f332963fc1d8d5009"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1872-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b1ca75bc090e64df3d80d4820fd771c906b5bb0ce320d8a7d76186fbc105c5f2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1872-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b460b95e3fc3a8a28747bf677c7e8239642b731ba8b11fa9b02edef12a909cb2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1872-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "27fa4c43bc3e43806cc3370bc9807a86fee290e3dafbcc9b02852e4e9d8017b8"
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
