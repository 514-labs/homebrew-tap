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
  version "0.5.1863-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1863-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f4d5389ea086f126d9f1356380ef3cdde6abe5e026b17a8f931c097869b8b2aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1863-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "64310694d9b1d3f797e985af4a55460c35c04774c994828e6ec19d98af59bb8a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1863-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "457061fffc5548dce4877a87a4794f567a785b3605c494c3794fc8284a854dfa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1863-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "74033f02cc2f7449be5db8684e313c76b608658d9f5cdcb26b280d0b28e90167"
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
