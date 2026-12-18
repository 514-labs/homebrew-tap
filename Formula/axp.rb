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
  version "0.5.1939-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1939-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "dd1cfcf585c2c0eda329d4c28bd885408e23bbc733507ffdafad5284056cce4c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1939-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ab27cc277a1e55f4e413230da4381b0872caca291df56d7b4f201601f7fd46e8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1939-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ee7c293c5ef4b6fe9548c552316b4a30f71b30acef5bdc25cfacec37924ec673"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1939-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "978e37c7aebb1b8bbfd85ce9be87cc1370bbfdf81a34b4f4bd1a84c1fe9d312f"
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
