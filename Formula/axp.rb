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
  version "0.5.1950-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1950-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "434d201e8c54dfa302aad1d161506ec9e4f8ccf5259d823d930b874319196751"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1950-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "561d4d9349ec1ba44ec6bd3fe60306501bffc3da47bec8b019485b71fc81ea6e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1950-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "170907082d464100ebd19aa78a5bc635627255965c186d9c381047e5d326cbaa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1950-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4c14f39a50d0ea04d095e5a6ba5bf702ea5a2298ba50d4cddc076199d16b331c"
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
