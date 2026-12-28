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
  version "0.5.2038-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2038-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e5a561a55d6f4c842a6adeeb8be255a6e1c1a551eedbc4aab408e4dcef97d345"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2038-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7cb1700fc46b40eaf423fdc35976b702b7164e802969db8bf6af0f1ad02c55fa"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2038-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ffcc581ced4bab45b06580b593239bbe9ed13fd1f083d7f894183a03870f107d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2038-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "768b5ed03eb522d361230aa1968bf161aff30a2b311d78c255b56a44c74bb71e"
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
