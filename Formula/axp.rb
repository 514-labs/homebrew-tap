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
  version "0.5.1976-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1976-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "7c2bb63eed0bc879cda0d78b92c9dfd742d2964dbb2ff518ee89f10b8d03c4cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1976-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "13e6247cefa7cb08b4f479d49c2f878bfa54ed6f46304bd1568ae88130ad8dad"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1976-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bd9584caa87c4d60b93f23383f9f5661c7c06c95b638297ba706582d71b46311"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1976-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "780cdce42ccfda6aa549a7272f36293e40e94094c4edceebdc255f3d90e04a44"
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
