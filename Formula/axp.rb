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
  version "0.5.1825-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1825-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1a00f6c52cdac1ad76d801c546c450806473531036ed9d9822b931cf2fc33047"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1825-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6d2527d12129847775763747a56f35ae1ae7f939a60363fbfd869cb136616da5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1825-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ba9e871b6d08054b5015a9ec181dc379d436d7e02df120fabd66b38a2ac32a01"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1825-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ebaef6df77b68b464f1c50c2735debe5337fdf2f237443f34552303b241a30a6"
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
