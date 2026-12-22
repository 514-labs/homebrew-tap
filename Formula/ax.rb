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
  version "0.5.1965-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1965-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "992e8922c17946535c130b2ee7bf746a116d5932fe214f8500333b7c4aafa17b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1965-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1b44ea3d69a189fb710979c4258aacd0032326c53fb02316054e8f1f17496e9f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1965-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c89a1893a2f643b0080fbb43a7e34b9fb7e4a5b293c6c89ce96822df3b195db5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1965-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a96f7ff989836255d77a9ecb7287661349b77fdc1c0650a03ecf473e020f5159"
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
