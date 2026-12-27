class Rund < Formula
  version "0.0.15"
  url "https://github.com/darwin-containers/rund/archive/refs/tags/#{version}.zip"
  sha256 "4cdffe93f2c3d6be118ba8cb41c5330bb4d4d6c51ddb47ee23fff27533cf2290"

  depends_on "go" => :build

  def install
    system "go", "build", "-o", "bin/", "./cmd/containerd-shim-rund-v1.go"
    bin.install "bin/containerd-shim-rund-v1" => "containerd-shim-rund-v1"
  end
end
