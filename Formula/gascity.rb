# typed: false
# frozen_string_literal: true

class Gascity < Formula
  desc "Orchestration-builder SDK for multi-agent coding workflows"
  homepage "https://github.com/gastownhall/gascity"
  version "1.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.1/gascity_1.6.1_darwin_arm64.tar.gz"
      sha256 "a3c92bc17bbd854fae59c1a151abc34c9904940f4475013a675c23635a3f439b"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.1/gascity_1.6.1_darwin_amd64.tar.gz"
      sha256 "ce8e46859cab397103545cf7285e8f8617be42fd438eb164c274c8130f4ddda4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.1/gascity_1.6.1_linux_arm64.tar.gz"
      sha256 "62f1392715443e610423a86ae70fe0039786cb47c5ce4a128d826775fc22e478"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.1/gascity_1.6.1_linux_amd64.tar.gz"
      sha256 "25069ca7885f439aec91cd4da21d09bca530775d89bbda907c56c6078068a094"
    end
  end

  depends_on "beads"
  depends_on "jq"
  depends_on "tmux"

  on_macos do
    depends_on "flock"
  end

  def install
    bin.install "gc", "gc-osc7501", "gc-write-mint"
  end

  def caveats
    <<~EOS
      Gas City depends on these runtime tools, installed as dependencies:
        beads (bd)  - issue tracker
        dolt        - beads storage (via beads)
        flock       - file locking
        jq          - JSON processing
        tmux        - session management

      Get started:
        gc init <city-path>      # create a new city
        gc start <city-path>     # start an existing city
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gc version")
    system "#{bin}/gc-osc7501", "version"
  end
end
