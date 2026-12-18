# Generated with JReleaser 1.27.0 at 2026-12-18T23:41:28.555001193Z

class InfinispanCli < Formula
  desc "Command-line interface for Infinispan data grid"
  homepage "https://infinispan.org"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev02/infinispan-cli-16.4.0.Dev02-linux-aarch_64.zip"
    sha256 "fde34f8bd2d29e967d35277b828a83eac6ffaf67c3db20f0c3a57d5dfa4c6b8f"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev02/infinispan-cli-16.4.0.Dev02-linux-x86_64.zip"
    sha256 "f966134298331dcfd4ac2c0ce5ad0d76e18fc74f0407c7c071884da11fa92db1"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/infinispan/infinispan/releases/download/16.4.0.Dev02/infinispan-cli-16.4.0.Dev02-osx-aarch_64.zip"
    sha256 "687fae5a9516239e0325ff5f79efbbdd76572f72cea8f5c12d718bc7dc191b36"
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
    assert_match "16.4.0.Dev02", output
  end
end
