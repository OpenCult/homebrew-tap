class Opencult < Formula
  desc "Discover, install and deploy free, open source tools"
  homepage "https://opencult.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.0/opencult-aarch64-apple-darwin.tar.gz"
      sha256 "bfb2e4d4cf108256d2a6074ee4053704832d4fc329e1458c2e705989829cb2bd"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.0/opencult-x86_64-apple-darwin.tar.gz"
      sha256 "bc6dcc52b032b95667ade3f4c1ea619036c42f25225c7ccb7b511414436df6f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.0/opencult-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21ff6745765c975d5e86b1e508350f8543434cf781a4b71343d0c8d0e083de37"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.0/opencult-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8c2b7754a5579c504ccbb066b18a4fd1c5a7f03e2d55bf6d32dddc3b6c003e9"
    end
  end

  def install
    bin.install "opencult"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencult --version")
  end
end