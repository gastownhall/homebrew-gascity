# typed: false
# frozen_string_literal: true

class Gascity < Formula
  desc "Orchestration-builder SDK for multi-agent coding workflows"
  homepage "https://github.com/gastownhall/gascity"
  version "1.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.2/gascity_1.5.2_darwin_arm64.tar.gz"
      sha256 "d4a568fd7cf6ba764f9bf9372612ab03adc32d7e8f51847e7f99343bbe3b85da"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.2/gascity_1.5.2_darwin_amd64.tar.gz"
      sha256 "b94cfc82e4f533b12354343a42ada96c9bcc11d71c3ef09b7f944dd32bbd909b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.2/gascity_1.5.2_linux_arm64.tar.gz"
      sha256 "0ba00f138e87f0cfb11bae447ee1b6ea7aa92bdd79111ccfa588e52b697c3044"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.2/gascity_1.5.2_linux_amd64.tar.gz"
      sha256 "b83a3b0d43ccc914f3d8df3504c3061641daeed4a9c036069b789c75f8f7fd7d"
    end
  end

  depends_on "beads"
  depends_on "jq"
  depends_on "tmux"

  on_macos do
    depends_on "flock"
  end

  def install
    bin.install "gc"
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

      Gas City 1.5.2 supports bd 1.3.x and 1.4.x. Moving to bd 1.4
      migrates every beads store one-way: read the 1.5.2 release
      notes first. With bd 1.4 installed, gc start prints the
      migration steps for each store that needs them.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gc version")
  end
end
