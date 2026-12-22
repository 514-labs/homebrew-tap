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
  version "0.5.1969-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1969-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "17ceffd045d52de9b04a4f4b20138fca5a1daaf231051af3b89a896b5dd4b609"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1969-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f212c0acb06cb12504559520e321275a4550781eff64c94dab72e35ab250e66c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1969-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9dff966645f8a0d74ece9a8f29cb38bd87547a2b1d666d82403613cbc0040822"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1969-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c10cec01b41cd335303b05c732635717bcb6bb189dde69469ff8ac3ffa7387df"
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
