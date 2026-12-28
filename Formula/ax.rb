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
  version "0.5.2048-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2048-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5e3e8fa206c4974a4cc2f154548636f222cd66573295a0ffadc5046f2802cf61"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2048-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9c4626dab0faad708b36e0908d771f58d0c8f87c612fbc97787ee469979d24b7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2048-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b6a585806c128afb7b42a8a3d770967d161785c7e2009287845639d5b34cb64f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2048-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "eddacf5e86859d91ca8f34bff11fe0584f40144e178441ba7210ed86be3490a0"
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
