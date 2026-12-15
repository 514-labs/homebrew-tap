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
  version "0.5.1882-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1882-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c025c55971df290b55969e1c9dbcfbaf6d9e98f0530431c29d9a85dbe1710a5f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1882-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1f7c42e4c6ab26f2450c01c824c34a80aae152349c81d8fe25c0461639da9e33"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1882-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "07404b343c1076268aa1d228fc0ad2421869c362120042e3f47f96dcea6e6c56"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1882-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4cfec555e31820f796f9c82f995e75d9c4a23f54cecaffe1fee2ddc14ca98884"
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
