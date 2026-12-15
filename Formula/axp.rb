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
  version "0.5.1885-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1885-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ad25fcc1656cc0b70f11ef4569bc5225a3dd2217c3026fd77b407d70f3ac5259"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1885-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f099febbb6932e944dfc1c81a4c2030d8241ea16a77d49b4d4f04023fd910a2b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1885-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9f267b33b952280f1a19bb7d5bdbfa0d693782b4c071feb17341fd6789a5ae89"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1885-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "464d2fc61034f356bafb348b60328f097a2cdb91cad032ef69b6f99601cd93b6"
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
