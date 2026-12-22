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
  version "0.5.1967-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1967-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "03a80de89f84ebd27a4ce7e61e87a0e5c1bd142e224c8d9604062a1a7f8838dd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1967-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "efa2884e3f11b8e7e7d271cb1d1932e5bdd24e58c62340818b8dbb59080cdf43"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1967-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d03e70b0e84912a0560b51bb58e038397cfdd0cd1540e94cc5b4aed508849d91"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1967-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f1729581032a2bc7f95d7a1226efdc0d91167d98095bd4269ccb6962da46993a"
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
