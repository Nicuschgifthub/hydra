class Codezero < Formula
  desc "CLI setup wizard for running CodeZero locally"
  homepage "https://codezero.build"
  version "__VERSION__"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-x86_64.tar.gz"
      sha256 "__MACOS_X86_64_SHA__"
    end

    on_arm do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-macos-arm64.tar.gz"
      sha256 "__MACOS_ARM64_SHA__"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/code0-tech/hydra/releases/download/v#{version}/codezero-linux-x86_64.tar.gz"
      sha256 "__LINUX_X86_64_SHA__"
    end
  end

  def install
    bin.install "codezero"
  end

  def caveats
    <<~EOS
      codezero runs CodeZero with Docker. You need Docker with the Compose v2
      plugin (`docker compose version` should work), e.g. Docker Desktop:
        brew install --cask docker
    EOS
  end

  test do
    assert_match "codezero", shell_output("#{bin}/codezero --version")
  end
end
