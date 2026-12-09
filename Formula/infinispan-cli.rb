# Generated with JReleaser 1.27.0 at 2026-12-09T12:39:51.03276254Z

class InfinispanCli < Formula
  desc "Command-line interface for Infinispan data grid"
  homepage "https://infinispan.org"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/infinispan/infinispan/releases/download/16.3.3/infinispan-cli-16.3.3-linux-aarch_64.zip"
    sha256 "02b8a8195665ea78481c08d6bc2f0aed239369f60fad410f65e327df4f6ff562"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/infinispan/infinispan/releases/download/16.3.3/infinispan-cli-16.3.3-linux-x86_64.zip"
    sha256 "f1af190dc48d3f0e8f8901f6e184b28ce0b336a7eabc7751bdb4254e17585d87"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/infinispan/infinispan/releases/download/16.3.3/infinispan-cli-16.3.3-osx-aarch_64.zip"
    sha256 "304b2d33e4886c86f8d62f7fc12f6c4feca0a5523343d7fe2a41b1ffaf55a1a8"
  end

  def install
    # Each platform ZIP contains a single root directory
    # (infinispan-cli-<version>-<platform>/) wrapping the binary and completions.
    # In a multi-platform formula each platform's root directory has a different
    # name (the platform suffix differs), so it cannot be referenced by a single
    # JReleaser token — that would bake in only the first artifact's name and
    # break on every other platform. Resolve it at install time with a glob.
    root = Dir["infinispan-cli-*"].find { |d| File.directory?(d) } || "."
    cd root do
      bin.install "infinispan-cli"
      bash_completion.install "completions/infinispan-cli_complete.bash" => "infinispan-cli"
      bash_completion.install "completions/infinispan-cli_dynamic_complete.bash" => "infinispan-cli-dynamic"
      zsh_completion.install "completions/infinispan-cli_complete.zsh" => "_infinispan-cli"
      zsh_completion.install "completions/infinispan-cli_dynamic_complete.zsh" => "_infinispan-cli-dynamic"
      fish_completion.install "completions/infinispan-cli.fish"
      fish_completion.install "completions/infinispan-cli_dynamic.fish" => "infinispan-cli-dynamic.fish"
    end
  end

  test do
    output = shell_output("#{bin}/infinispan-cli --version")
    assert_match "16.3.3", output
  end
end
