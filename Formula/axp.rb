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
  version "0.5.1957-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1957-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ba061889571dfb343d0020d15b3d162975365ab42a2221f963b3d42b80eba416"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1957-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "373e4534525277fddbc1c80456761e63aed9f9faf6b7d28bcbe6be6cbd8d6526"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1957-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3b8bab5c0cadc08d832f56667d06aa1da90ae913a7f3289c3efe1d53dace12b0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1957-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "71b67569271572916fded736759c4f0cc198bbbcea0d94b8663d38f3a11a4331"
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
