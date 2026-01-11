class Guardian < Formula
  desc "Stop AI slop before it hits your codebase"
  homepage "https://guardian.sh"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cglabs-ai/guardian/releases/download/v1.1.0/guardian-darwin-arm64.tar.gz"
      sha256 "6a94013e1f37160b8342ee83f601c7c63e4074b2742f087a1479fe24cf9746b7"

      def install
        bin.install "guardian-darwin-arm64" => "guardian"
      end
    end

    on_intel do
      url "https://github.com/cglabs-ai/guardian/releases/download/v1.1.0/guardian-darwin-amd64.tar.gz"
      sha256 "42e875df5626861c4c0093c2ea915b0fb0ed2570a097f75280172efca28dcb7f"

      def install
        bin.install "guardian-darwin-amd64" => "guardian"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cglabs-ai/guardian/releases/download/v1.1.0/guardian-linux-arm64.tar.gz"
      sha256 "68962183cd5cf7fbd734436c97f488f32df1b6e0aa8d6bb7d558f45065512061"

      def install
        bin.install "guardian-linux-arm64" => "guardian"
      end
    end

    on_intel do
      url "https://github.com/cglabs-ai/guardian/releases/download/v1.1.0/guardian-linux-amd64.tar.gz"
      sha256 "4cc40cd474de60893ab54432335c36c9425e05abe04131abdc8b5aef06ddc480"

      def install
        bin.install "guardian-linux-amd64" => "guardian"
      end
    end
  end

  test do
    system "#{bin}/guardian", "--help"
  end
end
