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
  version "0.5.2001-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2001-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "bb65403567d6bf4f68ae07ad081b33363c148941263968e856deaa555ba2bae2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2001-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1721ed006cbb1a7f816f4185a84241bc5772c698ae61529de8071e43fa176926"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2001-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9d3e28a1614ea29e07b522153224f02063fb29349e371a7857980fb3774f7013"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2001-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "459dafa9313a3a4ca1cbcdd6bf6ea6d4522533f42d2325c0dcc5dc215de91fe2"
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
