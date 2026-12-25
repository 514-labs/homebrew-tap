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
  version "0.5.2016-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2016-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6efc6a9141ad9e0e29349d6ee2e2e37ff46da89dc5db9ea0869eb13ed367f115"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2016-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8b2f8d52697d9bd606a312e5352d0ccd51d8bf0a2322f4941d9fe5fd21745ba6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2016-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "258d8640170912a34344636f98d9e854f6805252882e68c88dd761859f6a97e3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2016-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5b2982103531868009da2c75dfb1e145ad86cacdebfd420953053a2cde9167e2"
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
