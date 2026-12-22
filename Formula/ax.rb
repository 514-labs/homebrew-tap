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
  version "0.5.1973-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1973-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "913e846a81798294b6effc1542cbf145bc1c52f82839f6ab95aae0f9335106c6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1973-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4237632926f3191fba3d8f60fad9c33aed520d6fdf287826730efe2a993c3f52"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1973-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e157de623056bea5682a5a7eab0cc75f657da601d218f8ae3a1f4cd6efa38353"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1973-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "82fed784026944f71323b4e31a8a8aaa078bd3e1778da3e4a37c0c78043afb02"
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
