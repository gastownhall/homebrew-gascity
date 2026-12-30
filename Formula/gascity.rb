# typed: false
# frozen_string_literal: true

class Gascity < Formula
  desc "Orchestration-builder SDK for multi-agent coding workflows"
  homepage "https://github.com/gastownhall/gascity"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.0/gascity_1.6.0_darwin_arm64.tar.gz"
      sha256 "9fadded98eb8337e14147269c10dda46d8508a9d5a237149260933939a37de7a"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.0/gascity_1.6.0_darwin_amd64.tar.gz"
      sha256 "deede8dddad45e7484a6003e1af3009e788b790c579c191042d7bf3e171a1557"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.0/gascity_1.6.0_linux_arm64.tar.gz"
      sha256 "043ae309e0bafcfe804f4042105a506a52323ae7f5e2909f34d0af5c995e221c"
    else
      url "https://github.com/gastownhall/gascity/releases/download/v1.6.0/gascity_1.6.0_linux_amd64.tar.gz"
      sha256 "4e4436e59c881c69ae0a116645d34e122b188e47e2649c584cf0a78c8d0f399a"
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
