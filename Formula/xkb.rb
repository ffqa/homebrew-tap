class Xkb < Formula
  desc "Spec splitter, conflict-aware kanban scheduler and two-stage verifier"
  homepage "https://github.com/ffqa/xkb"
  version "0.1.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ffqa/xkb/releases/download/v0.1.9/xkb-v0.1.9-darwin-arm64.tar.gz"
      sha256 "a21b52c7b3e863bb1de7f00abab0177a40c4dd5fa9d9946623940267d54d0e25"
    else
      url "https://github.com/ffqa/xkb/releases/download/v0.1.9/xkb-v0.1.9-darwin-amd64.tar.gz"
      sha256 "24c06609221195c270dce1f84dc7895ac47770f71a0db2a4301b92b5b8cb0289"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ffqa/xkb/releases/download/v0.1.9/xkb-v0.1.9-linux-arm64.tar.gz"
      sha256 "6b43eb4efb4a80a5bf8957e94865f48031c20f2bf5d8693f2421e7cf5f95bb73"
    else
      url "https://github.com/ffqa/xkb/releases/download/v0.1.9/xkb-v0.1.9-linux-amd64.tar.gz"
      sha256 "a86b4e7b4600320f823bb69e18ae895b3ed904fe793ddd237f6726d51fca38d2"
    end
  end

  def install
    bin.install "xkb"
  end


  service do
    run [opt_bin/"xkb", "server", "--port", "7790"]
    keep_alive true
    working_dir Dir.home
    environment_variables XKB_SERVICE: "1"
    log_path var/"log/xkb.log"
    error_log_path var/"log/xkb.log"
  end

  def caveats
    <<~EOS
      启动常驻调度与 HTTP/SSE 服务:
        xkb server --port 7790

      终端看板:
        xkb
    EOS
  end

  test do
    assert_match "xkb", shell_output("#{bin}/xkb version")
  end
end
