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
  version "0.5.1937-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1937-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "de7878ea911dc1b3df7d819a2553ec4bc371c70681697cbdbcd0a6e664197f20"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1937-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6ae89d2e2de4bfe6ed24f3037a019e675a42157ba0f123af91624248ef8c5ed8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1937-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1516c4fdbb891a7e2b166182048b5dfd7e3626f9fc0ef1583c4a925d691a81e4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1937-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "52b35936dd4412b7dfacb9dc43b7a434c9d7300c48faf709965c9c756655a5a3"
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
