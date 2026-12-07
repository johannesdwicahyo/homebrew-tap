class Wokku < Formula
  desc "CLI for Wokku Cloud — deploy and manage apps, databases and storage"
  homepage "https://wokku.cloud"
  url "https://rubygems.org/downloads/wokku-cli-0.13.2.gem"
  version "0.13.2"
  sha256 "769a7c230c1a4b1d6974961f811f2fc483325b6f48e8ebd9e6be9f0170c979e5"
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
