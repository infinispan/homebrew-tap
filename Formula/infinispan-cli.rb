# Generated with JReleaser 1.27.0 at 2026-12-18T21:00:00.307630304Z

class InfinispanCli < Formula
  desc "Command-line interface for Infinispan data grid"
  homepage "https://infinispan.org"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev01/infinispan-cli-16.4.0.Dev01-linux-aarch_64.zip"
    sha256 "688c5280b83eca33cb802bc68134feca1a4c609957f7a2413becd6d98e7b3cce"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev01/infinispan-cli-16.4.0.Dev01-linux-x86_64.zip"
    sha256 "356f497ddde0841aedfe17fdb6aefa5c2a047df90609ace29f2a91f3ccae734c"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev01/infinispan-cli-16.4.0.Dev01-osx-aarch_64.zip"
    sha256 "19e34172c10e25540812a9b718ae2c3eda84a46a97873bdeced0b6f6f0324891"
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
    assert_match "16.4.0.Dev01", output
  end
end
