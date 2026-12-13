class Sealpost < Formula
  desc "Encrypt secrets and files to GitHub SSH public keys"
  homepage "https://github.com/truesysadmin/sealpost"
  url "https://github.com/truesysadmin/sealpost/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "1023cbbd095ee98f2ac09cf5017f7c03cdde955642c2764928583cdc7c593803"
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
