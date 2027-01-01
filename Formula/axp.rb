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
  version "0.5.2081-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2081-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d38f366ebb5548fe3f4d8fed5fbd6e05302b9cd046896465c8403804a3dd305b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2081-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ca0f6ef4480883b8131810711a71487901b4a31ee921278351883a330de501cf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2081-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "64e52728f978f61ffcf978edff055ada1c1df62dc7ad5f67ad87ce351dfae6e2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2081-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ee6b84d94c38aacddd76f5f6433aff52174889ece631a257cd3eb898e361fea0"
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
