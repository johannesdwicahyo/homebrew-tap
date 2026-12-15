class Wokku < Formula
  desc "CLI for Wokku Cloud — deploy and manage apps, databases and storage"
  homepage "https://wokku.cloud"
  url "https://rubygems.org/downloads/wokku-cli-0.17.0.gem"
  version "0.17.0"
  sha256 "3e28dfc4cd1126c729f6b721d0658dbbeeb0a99ac5c3493242ae21f092ff09c3"
  license "MIT"

  depends_on "ruby"

  def install
    ENV["GEM_HOME"] = libexec
    system "gem", "install", cached_download,
           "--no-document",
           "--no-user-install",
           "--install-dir", libexec
    bin.install libexec/"bin/wokku"
    bin.env_script_all_files(libexec/"bin", GEM_HOME: ENV["GEM_HOME"])
  end

  test do
    assert_match "wokku/", shell_output("#{bin}/wokku version")
  end
end
