class Pkg < Formula
  desc "Install and find packages with mise, recording each one in your mise config"
  homepage "https://gotpkg.dev"
  url "https://github.com/gotpkg/pkg.git",
      tag:      "v0.1.3",
      revision: "41ccc4ae20137fd076cb536b5ce8696bca48d66f"
  license "MIT"
  head "https://github.com/gotpkg/pkg.git", branch: "main"

  bottle do
    root_url "https://github.com/markmals/homebrew-tap/releases/download/pkg-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "b3243a63922f5a340de1405caa231d55f79a21890f5c0a555780dd52aa107a05"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "705f4bb003c1c9e29fca04b70ca1db6c36cc1d6594dd289f9958dc3ef1d97063"
    sha256 cellar: :any_skip_relocation, arm64_sequoia:     "79d6774cc6c596e23a508795b17d3975e821798724163cdf4bb1933a8c83d167"
    sha256 cellar: :any,                 x86_64_linux:      "024d48e33f5529d7402436b05a3d064132b4f1b14cb59abbc5270d85a48caa3f"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/pkg")
  end

  def caveats
    <<~EOS
      pkg installs and records everything through mise 2026.11.9 or later, which
      it runs from PATH or from PKG_MISE. Install mise from https://mise.jdx.dev.

      `pkg setup` installs mise too, but it also declares github:gotpkg/pkg in
      your mise config, which installs a second copy of pkg beside this one.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pkg --version")

    ENV["PKG_MISE"] = (testpath/"missing-mise").to_s
    context = JSON.parse(shell_output("#{bin}/pkg context show --output json"))
    assert_equal version.to_s, context["version"]
    refute context["mise"]["found"]

    error = JSON.parse(shell_output("#{bin}/pkg list --output json 2>&1", 3))
    assert_equal "PRECONDITION_FAILED", error["error"]["code"]
  end
end
