class CmdV < Formula
  desc "Paste clipboard images into Finder as files with Cmd+V"
  homepage "https://github.com/serkanemir/cmd-v"
  url "https://github.com/serkanemir/cmd-v/releases/download/v0.1.2/cmd-v-v0.1.2-macos-universal.tar.gz"
  sha256 "b4eb42b782d7d45509612db041e008629b3df470e97feb0c8e780396c508a632"
  license "MIT"

  def install
    bin.install "cmd-v"
  end

  service do
    name macos: "io.github.serkanemir.cmdv"
    run [opt_bin/"cmd-v", "run"]
    keep_alive true
    log_path var/"log/cmd-v.out.log"
    error_log_path var/"log/cmd-v.err.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmd-v version")
  end
end
