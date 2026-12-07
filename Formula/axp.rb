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
  version "0.5.1839-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1839-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9614797d2de4266cd588d186b20109b71ae4a5cdb0598e2950894154f08e187e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1839-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "99e45535c70d9dfa8291158cbf9d40f818434cc7fca8b83b70df4d4d5b799139"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1839-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "03eddfa634535578f0776a5b05bb3bc0bca80b29591970bf18328ba1f2a2812c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1839-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e90f83fddc6970d91798cc8f0a2b296d73bd7b20034bf271fd9f32181215bebd"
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
