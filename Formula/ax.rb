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
  version "0.5.1869-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1869-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "78a910eb0f56e51a8c2edfc87191ab6c3aac96caeb1bb25836aba73b2a0aa5d0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1869-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d05aebb74a764d94840746bce893fd5bb884ada43c42e096ca0b131c87cc6bbd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1869-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b55ed30207edb4f905f6e6bd16f73cb95f4c520de185e690c4471ce04cfa2762"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1869-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3e7a2140fd61123b872ff33daa9a7e174865aecde71b93ec1fb1d3c1e461a013"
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
