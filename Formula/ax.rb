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
  version "0.5.2069-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2069-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "53fe31be1774669da1de95bf0c28f7397c7c1622f29688d9718711724cd9a8f5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2069-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f15fcc69eff1667a31a2cba842d0dc49d916f3b1f1fa209538b89ac3eef6dbc4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2069-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "45e994b80e0566b350c6419223d99e2b90f2bdd2311c67b9562e2deb60db51db"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2069-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cfb97e74b88c10734a11a513752a73b5404218802ede2e1e9acf4a4dc4b83ef0"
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
