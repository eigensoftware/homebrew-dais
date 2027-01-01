class Dais < Formula
  desc "State machines, founder gates, and 3D HQ for T3 Code"
  homepage "https://dais.sh"
  url "https://github.com/eigensoftware/dais/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "4db1bfe8a1a19fb3fef4578cd74c731da79ff6f7d477f1986c355868d2872af4"
  license "MIT"
  head "https://github.com/eigensoftware/dais.git", branch: "main"

  # No formula dependencies: the harness is pure Python stdlib and runs on macOS's system
  # python3 (guaranteed by Command Line Tools); git and sqlite3 ship with macOS.
  # The built 3D HQ frontend is precompiled under web/dist/.

  def install
    # The `dais` launcher resolves sibling harness/ and web/dist/ relative to itself.
    libexec.install "dais", "harness", "design", "README.md", "LICENSE"
    (libexec/"web").install "web/dist"
    (libexec/"VERSION").write "v#{version}"
    bin.install_symlink libexec/"dais"
  end

  def caveats
    <<~EOS
      Dais manages company state machines, founder gates, and 3D HQ while T3 Code
      runs your agents:
        T3 Code: https://t3.codes

      Get started:
        dais init ~/my-company
        mkdir -p ~/.dais && echo "home=$HOME/my-company" > ~/.dais/config
        dais scaffold product --template coding
        dais web

      Register Dais as an MCP server in T3 Code:
        { "command": "#{opt_bin}/dais", "args": ["mcp"] }
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/dais version")
    assert_predicate libexec/"web/dist/index.html", :exist?
    ENV["DAIS_HOME"] = (testpath/"ws").to_s
    system bin/"dais", "init", testpath/"ws"
    system bin/"dais", "scaffold", "product", "--template", "coding"
    system bin/"dais", "lint"
  end
end
