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
  version "0.5.1822-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1822-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "46660f20fa670dc5ae34a1dfda471d9660bb0378878ffffe0012e113595e6739"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1822-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a63d78cef059b9641fdb509f25230ac9c242ffd30f5209ed7a432a1f18642505"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1822-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c98958d58cd10f467dc2166b2f193f40584f2eefda676151d9a3511a563accdc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1822-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a286016dba5223d037f3db592f1b51823962919d0e22122cf67b661642c7dfb3"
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
