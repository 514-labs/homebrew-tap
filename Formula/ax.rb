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
  version "0.5.1994-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1994-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "393295a0714dd95a9f40801d24be1b2fcb83eaf2d7da2b043a8bd3cd81b95607"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1994-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "936ccebb025c05a431706bb48195728377dad5c4e0530fd1465ae6ec4dce9582"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1994-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "81ce1be44422369f51ed0fd50431f81836e424186e36ec1b7e51cdcd5a9b96ad"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1994-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "40eafcefe077f22fac650c6d7ecb65017eea9249f2adc221555faaacc5126eeb"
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
