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
  version "0.5.1968-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1968-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e351b742d9bf0454814ae6de70237c615484b65175d99ccf4bafec13d771ef95"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1968-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fe7b56495125382faac23e04a2297d87c6b50d4514fab2f8292871bfc69204e7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1968-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cf4f518fcca05d9fd33544c085149cf2317680e5983079d7ef35730b9ea62fa9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1968-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "860e6ebddae6684895cc7e7099871d3d47370facd1cd5cca438440a3070f1c20"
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
