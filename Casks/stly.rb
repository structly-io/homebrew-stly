cask "stly" do
  version "0.1.97"
  sha256 "86fc9ef7b6e1ed7df36c49b2c4ac7c8ce84d49bb0247df06588fed3cbac05939"

  url "https://github.com/structly-io/stly/releases/download/stly-v#{version}/stly-darwin-arm64.tar.gz"
  name "stly"
  desc "Agentic CLI for the Structly catalog"
  homepage "https://github.com/structly-io/stly"

  depends_on :macos
  depends_on arch: :arm64

  binary "stly-darwin-arm64/stly"

  # Not yet signed with a Developer ID or notarized; clear quarantine so the CLI can run.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/stly-darwin-arm64/stly"],
        must_succeed: false
  end
end
