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
  version "0.5.2004-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2004-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "2fa091f6f8491da09f4e36ebfb35c838f9d68e4bc2b974eb51cadd676112c179"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2004-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4962cbf8c2842cc8fdd1ebc73faf2f47c48d19e6b168ba53e1f8083294a42204"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2004-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "faa3c7f3363661af0f3a36c14775d606dc071175db034294ca7b3a5f488cfd44"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2004-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "89145880a096ecb65600ec2faae75e7ca8a4378e8cbd09669036891009591737"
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
