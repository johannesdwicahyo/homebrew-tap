class Wokku < Formula
  desc "CLI for Wokku Cloud — deploy and manage apps, databases and storage"
  homepage "https://wokku.cloud"
  url "https://rubygems.org/downloads/wokku-cli-0.14.0.gem"
  version "0.14.0"
  sha256 "ba24cdb9a9df4b0b45627a7af3c3fee6dc059446af7792f3aa76a80aa6672510"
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
