class Opencult < Formula
  desc "Discover, install and deploy free, open source tools"
  homepage "https://opencult.org"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.2/opencult-aarch64-apple-darwin.tar.gz"
      sha256 "2155baaced5bd7eff95054557c8d923df060513d52613c8f08267d74936457a5"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.2/opencult-x86_64-apple-darwin.tar.gz"
      sha256 "dd7f165a56d00a7a2e7af81db1bc70dd52df2ddd91c329060a14b9df46287603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.2/opencult-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b184026e3a932a75049db5bb0a381519311635181d895bb56ac30c7121cf1d0c"
    end
    on_intel do
      url "https://github.com/OpenCult/opencult/releases/download/v0.1.2/opencult-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ad8e5ed2d98e069d55835adadbcd5b5fb3a4811fcac60aad1bede48ba9411b7"
    end
  end

  def install
    bin.install "opencult"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opencult --version")
  end
end
