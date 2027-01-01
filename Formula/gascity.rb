# typed: false
# frozen_string_literal: true

class Gascity < Formula
  desc "Orchestration-builder SDK for multi-agent coding workflows"
  homepage "https://github.com/gastownhall/gascity"
  version "1.6.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.2/gascity_1.6.2_darwin_arm64.tar.gz"
      sha256 "69c86120efc64fd0eb36b8c676b831ca2b03c480294f2aae6dc00de506a6ad81"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.2/gascity_1.6.2_darwin_amd64.tar.gz"
      sha256 "314926510cb96edcd91268b815df693760a1419c6430c3c08edd288f5487ca2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.2/gascity_1.6.2_linux_arm64.tar.gz"
      sha256 "d0abe69e6ca314e6c5b9d6fb3e3662dc9ee74e3d3c9ef588d015791cbba96853"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.2/gascity_1.6.2_linux_amd64.tar.gz"
      sha256 "56df87201ff6f85311b79d1423c2012862e943d6c7e8f437e6b214787ecd772a"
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
