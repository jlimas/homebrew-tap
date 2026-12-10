class Mongoquery < Formula
  desc "Read-only MongoDB query CLI"
  homepage "https://github.com/jlimas/mongoquery"
  version "2026.12.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.1/mongoquery_darwin_arm64.tar.gz"
      sha256 "ac9df544b70e30770510583abce6dd7843768a5131e745c66a029e354cd3f4dc"
    end
    on_intel do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.1/mongoquery_darwin_amd64.tar.gz"
      sha256 "3ff96bf1a9855b64e3927aad1b349d34c90c71da41263c7bcaff392db4144e52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.1/mongoquery_linux_arm64.tar.gz"
      sha256 "f8a1e67ae8e7edd5024ed072dfd253ae67420cbcd6b909c757a0427401b9bfdd"
    end
    on_intel do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.1/mongoquery_linux_amd64.tar.gz"
      sha256 "3d892ec0d648fe3d43a920c0d3e6cbe881aedb625a8cb78b9a75de3b41abffc2"
    end
  end

  def install
    bin.install "mongoquery"
    pkgshare.install "config.example.yaml"
  end

  test do
    assert_equal "mongoquery v#{version}", shell_output("#{bin}/mongoquery --version").strip
  end
end
