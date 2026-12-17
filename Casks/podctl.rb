# The Homebrew cask for podctl. Scripts/package-podctl.sh fills in the version,
# build and checksum and writes build/podctl/podctl.rb, which is copied to
# Casks/podctl.rb in the tap (github.com/podeditor-app/homebrew-tap).
#
#   brew tap podeditor-app/tap
#   brew trust podeditor-app/tap   # Homebrew 7 loads no third-party cask until trusted
#   brew install podctl
#
# A cask rather than a formula: it installs the signed, notarized build, never
# one compiled on the user's Mac. The library beside podctl stays with it in the
# Caskroom; only the tool is linked onto the PATH.
cask "podctl" do
  version "0.7.1,463"
  sha256 "0c9bfcd1bfd09b34ff6143f5720576e5347d21595d89a1c400f5a93135187d80"

  url "https://podeditor.app/downloads/podctl/podctl-#{version.csv.first}-#{version.csv.second}.zip"
  name "podctl"
  desc "Read and edit PodEditor podcast projects from scripts and AI agents"
  # podctl's landing page; the manual's AI agents section links from it.
  homepage "https://podeditor.app/podctl/"

  livecheck do
    skip "Published with each PodEditor release"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "podctl/podctl"
end
