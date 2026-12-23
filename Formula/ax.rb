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
  version "0.5.1983-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1983-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4895f031e0d99694c834fcca8965eefe38e5838f0fb7d399bff2a6b58d0864d9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1983-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "dfd4904c91495c02e70e02279e76143315f372a8798e4a87366fb3738e4f5e3d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1983-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ede58fabd6332468730901453a171010e2b3406a425934fd4acf6c704e8ae507"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1983-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fc9f722b275441aef6347e45594d6b1aa0e30a440d8a2859ad53009d4726af8d"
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
