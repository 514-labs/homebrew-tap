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
  version "0.5.1825-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1825-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "38e4cff3c74024fce0bdadbe0e64cffffa1ad3cbc6596d366354380dbc849659"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1825-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6ea2b0749cc5a2be70ba798c0db803ae0645ced27a24b5c2f7aef12d17f5f7ce"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1825-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f8c0505795cf943b834cce9f879faad6ff24e5e3832205516710e1f1d8614d24"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1825-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c661a4c29a7f67b9877f3a0078e3322d572debfacec79bcee61075dc079874f1"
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
