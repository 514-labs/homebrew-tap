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
  version "0.5.2034-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2034-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c5a115e236db26bb22f2bef11571b1af11cff48ba3dac31c5858f39b3c7f1f2a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2034-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7994651e3649c7f45d3983c149e5af3e17927c57989b1a9edaa488402e0b0e2b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2034-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7d545426e1de4a50624254496d23f6e2974a45f3015998532792399913af6611"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2034-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "91faee511b48c4314b178d501e112525d072ed60066390809fcc288fba85d92e"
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
