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
  version "0.5.2042-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2042-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "66178dc33933eb4cb1315b8c0b7574446cdc56e9add043ac36d653e238c4c490"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2042-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ccbf89976dead35702b9aa10f76ffa2ef8523e3689eda2a6a24991b5fd593c85"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2042-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6c4a21e6f328126a2885c219ce7021b5a1e6dd07adbc95263609892a2776129c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2042-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "08fd3a04eb6842b0676812b2d4c74e5590b6f62f44cc68034084a0149fbfc202"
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
