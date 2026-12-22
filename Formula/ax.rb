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
  version "0.5.1959-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1959-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "39d6ede4d6f911c9bce013f8b5b045b7c6dd38dbc9caaca950ca17fb99a656d9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1959-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "45fa390401b785ebebfaf2d22b41054c543c6e432242d7de41cfd57ab57daffd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1959-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3e0ebb09e6948ab66a51598146182a0e5a7a7043354a5e75df4c3269d05dd15b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1959-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bf47e8726d744cc4c57d9af21d65d34ca9c3817d3b436bfd58130234202da1e5"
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
