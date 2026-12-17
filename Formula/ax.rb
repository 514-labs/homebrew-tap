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
  version "0.5.1913-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1913-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e27763f43fad60a8853378e0bce223bacf2fdfd147a1c3c7509cab3333d5b372"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1913-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4a7607eba0088881295fb44ddb26fffacc36dd227c2ce9e5cd8fb5049a591452"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1913-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d02fe2553fdec5331e6e97f5e4114db37c57c4133ee38b3ef718d2a2cb4a04a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1913-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b225eea1235288852ddc7306a6badb5d2e7cc731121773979c2f3518305ad58c"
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
