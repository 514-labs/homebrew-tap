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
  version "0.5.1830-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1830-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0f324de58dbe8c4493896b0a03e266f0ff8a023dd1bf0e7ed607c0ca524e699a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1830-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b4cf2312b75c12f618e9f017e5c891fda40d2e460db4165de89a2fe8d3ab5afb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1830-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "60650672e710a1c773cc67f402f8b484cffa0a44f742d08f8e8d2133673646c0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1830-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "302fcc0a39aa912d76f6b7d8acf5d3f921cc48bd6a91fa46557e0fbeb66acf2d"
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
