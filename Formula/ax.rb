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
  version "0.5.2023-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2023-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "b7e8283332e8023d322f7cb38730c58e5cfbd12b6434c84025a48edc55fa9639"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2023-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fcb98b0497e3d815a20279a29f3628ff8ed36eed3d62f4b6916f30244f77dee1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2023-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f305e9e1aa1bc8636e181284f81a601361c9039b9d557a16b35a99183a2e54cf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2023-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "814e2b3d93e3d49f987402e47bf84a04624c41c6754d158d0f139b49368a8116"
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
