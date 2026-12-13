class Sealpost < Formula
  desc "Encrypt secrets and files to GitHub SSH public keys"
  homepage "https://github.com/truesysadmin/sealpost"
  url "https://github.com/truesysadmin/sealpost/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c5ec23acf7d1553f0d66a18014970c01e5c87b0934527511dff2bfebed4c2434"
  license "Apache-2.0"

  depends_on "age"
  depends_on "gh"

  def install
    bin.install "sealpost"
  end

  test do
    assert_match "sealpost", shell_output("#{bin}/sealpost --help")
  end
end
