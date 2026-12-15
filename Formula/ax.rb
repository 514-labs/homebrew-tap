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
  version "0.5.1887-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1887-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0daeac0abe54132468a450429ad7df27d747e08c8daeadde16fdd459e4657a49"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1887-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "cef19490bbf447f28bd1df76b72a974558b2ad7d2fdfd57f9fa79751528e231e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1887-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e73f84dc0a0ac2c5baaf2373f49b509268047ac393666714a7592e0f49d2b7b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1887-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5fed98289e4bbfb9f279813de4c7a0b2bdf3f20f6246ef0056843b1538f6797e"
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
