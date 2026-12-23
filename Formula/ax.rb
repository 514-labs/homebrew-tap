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
  version "0.5.1995-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1995-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e1222963e50fcdf420e64db1766ac18ac0d937d0851d0c4dd6f6e6f8658b4e07"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1995-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a606eddf43011cfaf253b3b96d933a97c2e4ef45077c72e692bab271e28b8fcd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1995-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3427a12d5ab6154471f6d25a658040828d3ba5876d45eb556a9a53d67ff1217d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1995-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6ecce00bc296524dbd83bcbb52c54b5eee75d1cabdecec7293a0063903a96083"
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
