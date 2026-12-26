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
  version "0.5.2022-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2022-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "28742aef21808177a8a5b1cfa5c1635dc394ad4a716dc68298bebb8b8063a2ef"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2022-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f9980c3dce8152944d435f56e39b31311e28edf735665817bcb2e98b9d24c982"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2022-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "62ddccd73d5ee3749f101c94feffa470e3c660c9d1e6230afce1594a031fdc77"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2022-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c92494718376e0eb719953ea3b78672c2c773584a7e8e0cd205d348eaf245105"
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
