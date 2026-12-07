# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1837-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1837-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0da5daa5d8a6f37c86d254e989bd9ea414c7653dfeb5207aa6367837212d7ee2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1837-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f3c30fcb4109e15316d573f427503203fec158cfa9c818cf14529e6ded676347"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1837-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1625ead2d1fab956d41b951e7e1762ce793e197fc33bf4a624a5cb77bee8b259"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1837-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8654bce2e1298325ef66675ac98fa8cdb10cbc4aa745038a3e139066c44d3dba"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
