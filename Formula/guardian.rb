class Guardian < Formula
  desc "Stop AI slop before it hits your codebase"
  homepage "https://guardian.sh"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/forrest-aleq/guardian/releases/download/v1.0.0/guardian-darwin-arm64.tar.gz"
      sha256 "2d5f69b86ad4f9375078aea01db7363d2e11910aacd0521f9174b80945a166b8"

      def install
        bin.install "guardian-darwin-arm64" => "guardian"
      end
    end

    on_intel do
      url "https://github.com/forrest-aleq/guardian/releases/download/v1.0.0/guardian-darwin-amd64.tar.gz"
      sha256 "3f365a4e2e14475a2bd4d3a2e11b26dc7d38a3e06f1c6ae1c1d8223f1e099cc3"

      def install
        bin.install "guardian-darwin-amd64" => "guardian"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/forrest-aleq/guardian/releases/download/v1.0.0/guardian-linux-arm64.tar.gz"
      sha256 "19420bc2b91a396ac32f97645165f5bf8edeb18ddfb47488cd5fba7df452ce33"

      def install
        bin.install "guardian-linux-arm64" => "guardian"
      end
    end

    on_intel do
      url "https://github.com/forrest-aleq/guardian/releases/download/v1.0.0/guardian-linux-amd64.tar.gz"
      sha256 "6a908e71c5016caf6236f57a2085e61d08a2e4a6ed7847c82e472769cf5a3069"

      def install
        bin.install "guardian-linux-amd64" => "guardian"
      end
    end
  end

  test do
    system "#{bin}/guardian", "--help"
  end
end
