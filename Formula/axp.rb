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
  version "0.5.1948-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1948-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "cb66a41535d1c51a176e6d58082e568aa02c008268f5255f7e644ed0f3de6312"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1948-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b3d591fbe97aa7e8bd0fa730986d6af91ba2343a153ee8ccafc98f9d4e536e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1948-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "05aca21eab84a6f74b9b9afca7d550e3d736fe5dd4a770173de1ee426f5197ca"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1948-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3a3c9a995c6f9abf151a4dbbc5d1aed41795cd3a8448ba76873d6f50c6b3c80c"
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
