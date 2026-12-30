# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2073-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2073-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "96f752381c599e96605646026f1823a8871aa3687fe683ba7742e71c52d75dbf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2073-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2330941ed0ab898d5a9f1b158c7195f827f448e7c6ed00cf29c94c5665dc2f3f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2073-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6d8efb8df4b3f876fb0f08f604348bee21c811db3f4a3c7fd4df1eb2355dcd83"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2073-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bd50a53c907482dea81088c0381ea668b9f82aab0cadab761048cf1b24b751d1"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
