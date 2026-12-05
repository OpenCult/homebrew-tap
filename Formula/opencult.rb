class Opencult < Formula
  desc "Discover, install and deploy free, open source tools"
  homepage "https://opencult.org"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.1/opencult-aarch64-apple-darwin.tar.gz"
      sha256 "ca294c6c8d57821f9ca9314bf98148e198b78a7f25c0cd88f3facf398e8ce1c2"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.1/opencult-x86_64-apple-darwin.tar.gz"
      sha256 "9c148b4431586a939c4c9a4811bb078cabf88e764011bc047eb3b8475f96c4c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.1/opencult-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7eebe2dd77829f1a71ca238243808f005ad08cada59f0db7da5fb70d5bc399f0"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.1/opencult-x86_64-unknown-linux-musl.tar.gz"
      sha256 "93c5c4e3baf90839f62900ed9ed13a1b694ea45a44e70e51a67853943be1b622"
    end
  end

  def install
    bin.install "opencult"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencult --version")
  end
end
