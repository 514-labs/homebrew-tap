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
  version "0.5.2029-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2029-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "94147de2a392c0c026c2207f4061537f6909249f6a011732b8fa57cfebd96716"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2029-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b9577205224b1a1b8abfc40205fa12d366034bc2d887975b2190f555970990f1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2029-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "45be97981d4317d7b77d9f3d2a107d4e086ba7cc8fd40eadf56820f7809694e2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2029-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2de36fa07ece2995a32c1c4a6450de16e7d443a957bd1e28465bfa9f44a345da"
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
