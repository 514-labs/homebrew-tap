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
  version "0.5.1963-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1963-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "573b153ae9efbf83425a2ebc2f2495c995973b9db71ec0e10612cf2b0e3b2728"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1963-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "069844118d79dbbcf7874c97ddca7a50efbda0c3027ae526733341514b686608"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1963-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7069e62fb5ed2c8de75284c5d11ad5361098db46365db7baa1c178dbbc0fda56"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1963-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e1df76de31f70d8c01710800835168b01226814a79d9ef797afb365d638d6f05"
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
