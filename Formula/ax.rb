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
  version "0.5.1918-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1918-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c8c86838b411f6cbeb81e0f55ab0ce3ab5d42a33d85a71e0fc93a669061125bc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1918-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e705d68e28020785f91b856c9d91139340755e8d9ccb702dc22f4809299482f8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1918-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ab9c9106ac02286a031cbd743fb3f0c360b9a0c80c76958fd1c368d43ce7fada"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1918-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2c924682860510d4462f1988c3db55bb76b2c51e6fb1d458236e5c52ae446d7c"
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
