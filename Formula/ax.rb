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
  version "0.5.2015-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2015-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ee2f8644b80fb56e10e5e0d8ec26a2cb6e63b9175680149b34949cb87ff022db"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2015-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ea9f70b84143820ff4385b46da57dd1aa7a41df9bf24eb2b9800cb863bfda46a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2015-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bf3fca68b2462f63cf324975094dde8a4677b824ab6560fe26500653c4503b5b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2015-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d148ad985aa6fcb74a0289c0e94494914a634ff6feca2598b7e8142d61de2a58"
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
