class Pool < Formula
  desc "Poolside coding agent CLI"
  homepage "https://poolside.ai"
  version "1.0.16"
  license :cannot_represent

  livecheck do
    url "https://downloads.poolside.ai/pool/pool-latest-version.txt"
    regex(/v?(\d+(?:\.\d+)+)/)
  end

  on_macos do
    on_arm do
      url "https://downloads.poolside.ai/pool/v1.0.16/pool-darwin-arm64.tar.gz"
      sha256 "0932af3eb2b57a863acacb664ec8b2b1d3a76c2570a788b086001608cc585f74"
    end
    on_intel do
      url "https://downloads.poolside.ai/pool/v1.0.16/pool-darwin-amd64.tar.gz"
      sha256 "6d75fae2d7de6c35b6b467b5f682935e3ecde8ff611cb620c56b7bd607e0afde"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.poolside.ai/pool/v1.0.16/pool-linux-arm64.tar.gz"
      sha256 "466343b66b03ee4e66476fcc69be1eb5bf8e9155a4ab73e0e72a232d1f8d2a12"
    end
    on_intel do
      url "https://downloads.poolside.ai/pool/v1.0.16/pool-linux-amd64.tar.gz"
      sha256 "e86aa8c9feef003540673ab494e91bfadc273218d531c43d662cafb69e464146"
    end
  end

  def install
    binary = Dir["pool-*"].first
    odie "expected pool-* binary in the archive" if binary.nil?
    bin.install binary => "pool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pool --version")
  end
end
