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
  version "0.5.1898-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1898-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fe2fa13f4cc34f245e408db68dcb674c17f57a482cd5c67d2037794a52850647"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1898-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b0947262c01fbc33364827a94f40426973ba93121afab29184f462f7fb4016bf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1898-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "86623d6cf1ca2a2170a60abe9804ddcdab10434240359c2f01da7446e8862a8f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1898-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b8b8dc8ebcf9693da4847d802235a8a40ee035e2c4872c5acf130f8e0b88f57b"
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
