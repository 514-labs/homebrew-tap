# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1898-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1898-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e2efe1402f85f6f6b58260d9a9202a0b8f18ce9171df18eb15ca20f239c763fb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1898-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "eaeeef3712b7aadbcfdbae079c0043bd02d55c4fbda942757ba140588d8d3915"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1898-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ed7d0da8b32c423aa0bc0bfda8a476cb3db29dfbd657fe08b3212cd36b21e1a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1898-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "86a7e83793aab0e76cf8278ec9b390aad3dd4b10572babfd6460f2cfa442a979"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
