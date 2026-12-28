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
  version "0.5.2044-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2044-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "607987f672ddef0c7191c9660261ce2721ab5aaf400ec03a4ce74268ebec694b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2044-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "72bf122c0c4ea4be29d51111dff846a11923417b2f3d26769e1941b51c0901d7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2044-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e580070dfecad6322153f921e5dfce676231b86acd1c3cbe76ca0685f6ac44e5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2044-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "01395ad155384801453caa4aa6507e56d3fb068ccdc4879ac7bade833be95185"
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
