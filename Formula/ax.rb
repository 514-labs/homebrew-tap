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
  version "0.5.1839-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1839-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2485660db7314b9f7c55995acb0d56793c6fafa64b4d5560c051664bd4437cd8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1839-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6373c1b2eed3f3897fb2a70b9174ff18fc3e48c235fde2092aff561980d65e02"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1839-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ca5d8fc1349c68d97275224bf356accee11d0918a5dd66b8aadb14b76ee43302"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1839-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ab2186edbcbf43174ffb2d4ff58c761f110d06bff47b5565915e0d7d98da9303"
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
