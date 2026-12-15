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
  version "0.7.1,452"
  sha256 "5a16b92c1bcf56882bb40b734ae6a3a07265b415380f55c67fae62a07793b65f"

  url "https://podeditor.app/downloads/podctl/podctl-#{version.csv.first}-#{version.csv.second}.zip"
  name "podctl"
  desc "Read and edit PodEditor podcast projects from scripts and AI agents"
  # The site, until Docs/agents.md (the podctl manual) is published; then
  # https://podeditor.app/docs/agents/.
  homepage "https://podeditor.app/"

  livecheck do
    skip "Published with each PodEditor release"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "podctl/podctl"
end
