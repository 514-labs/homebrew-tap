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
  version "0.5.1919-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1919-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f13d8172e2fca526302b5886ef74f74c8cd3a6950dded39c544f79a84491f2f8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1919-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6b999eb76dedd2ab55ad1ae438c6854150f65a8cdc8e9f111693713e42e3b0d9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1919-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "38059fd5e5b2a3af9737e2941466054c62c6c811fc9a44748983f240c11bcf4e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1919-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "71bae0f777e71e7706fabe284fbd77f4d20b7fbbcaa7961f2681606c8192d3f2"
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
