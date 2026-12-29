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
  version "0.5.2061-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2061-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4ba6ff4c865032fe65d42e35f5e3a5309de64baf853f93e1e170b600cd64f5d2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2061-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7719fc767c30b6c21c25b84e3f8319efce42d6b6d0fca9c756cffcb699b052bc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2061-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9ef1d0267f5c6fd4829a775f194cc87b8be422695117f3baaf4161b304425285"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2061-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7dc87a99152b5efccb6606e476939791245af00a3a127b16e5cb7cebdefe624c"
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
