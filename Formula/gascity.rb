# typed: false
# frozen_string_literal: true

class Gascity < Formula
  desc "Orchestration-builder SDK for multi-agent coding workflows"
  homepage "https://github.com/gastownhall/gascity"
  version "1.5.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.3/gascity_1.5.3_darwin_arm64.tar.gz"
      sha256 "2c3738cce205dd66386b07864c748ef946ea33bea09954447b2652bf1d1e60ab"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.3/gascity_1.5.3_darwin_amd64.tar.gz"
      sha256 "040bf7266055e9a4a376878f286f6e1706503ee89eb3c8125ffd1e98ef106a1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.3/gascity_1.5.3_linux_arm64.tar.gz"
      sha256 "adbc8e08dbe8df347400fc8be7c2b0e9eb947e1394b55bf3aef2f1b877eaf691"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.5.3/gascity_1.5.3_linux_amd64.tar.gz"
      sha256 "4399a4e926cf75338978a0cc0ac29f90448549cc3f61d8947f14672b6b73e4bb"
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

      Gas City 1.5.3 supports bd 1.3.x and 1.4.x. Moving to bd 1.4
      migrates every beads store one-way: read the 1.5.2 release
      notes first. With bd 1.4 installed, gc start prints the
      migration steps for each store that needs them.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gc version")
  end
end
