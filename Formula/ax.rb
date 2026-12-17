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
  version "0.5.1914-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1914-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a5946c5128f20d404e0c0c500f1e0af59e39033cc6f249245b4d4195fb0543f9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1914-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "851aeb172076de5d1427903ed5c308eb166066f413e4b0a47b5f829b72005bf2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1914-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "16074393cfbf933fa14b33b14bdb6e998c19d8b9b6f09602d74bf0cb2f57a34a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1914-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3438c6d78b12eda4264f4f2490e732529397911620f3c4f1fe7751b6ef264733"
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
