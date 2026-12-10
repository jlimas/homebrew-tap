class Mongoquery < Formula
  desc "Read-only MongoDB query CLI"
  homepage "https://github.com/jlimas/mongoquery"
  version "2026.12.10.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.2/mongoquery_darwin_arm64.tar.gz"
      sha256 "0984006dfce9178d3b970cac1eaa9cbdbaecfcd19058932ed93f606d1379687d"
    end
    on_intel do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.2/mongoquery_darwin_amd64.tar.gz"
      sha256 "57e7027e08820782c36841033634358b5c068160a78d9166de2c141a23aad010"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.2/mongoquery_linux_arm64.tar.gz"
      sha256 "057559401150b5cf87303678f6b37b3d60ee63d02f62701f07e998f72d89b03f"
    end
    on_intel do
      url "https://github.com/jlimas/mongoquery/releases/download/v2026.12.10.2/mongoquery_linux_amd64.tar.gz"
      sha256 "a47246b6d3addb575d8b6b970799ac8fb6669845041ea982cf35c551bcc5ab92"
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
