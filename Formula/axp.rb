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
  version "0.5.1838-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1838-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3b7223ea6c517c15c1a80f11df2cbba3fe9bc45dc93f9b49cb4051381e26c7f4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1838-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fa6ccd7d92b4f1a1ffc2b4c6a803ce7b418432432d70aab93d84c7ae714abfc6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1838-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "21c3465054ebc6305d036150d1ba032ebf0fb91d0b3795686aa6b45713542c7f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1838-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cc13bca8adc62203074884a6d99ce24f9e4c1ae8556d98afacb6d0d7412924f1"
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
