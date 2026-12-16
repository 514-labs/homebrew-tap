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
  version "0.5.1905-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1905-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "2d5f7844cd65662cb7b0bcd1d43e3623f7e3597fc713070dd1c49f094fd9fa8c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1905-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6068731bb9a5905185042c1fa1b7fbf56115d520a27b8c93643fe2dca7368b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1905-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fb0ca21a984dfdaf75a419d03a6ca433f0711b504c08bb0b05075474a638dd2e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1905-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "84b1a94ba7d48c6d8d8fcafab4fd68031abe69849a2672e0633573479ae6de3e"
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
