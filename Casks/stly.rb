cask "stly" do
  version "0.1.95"
  sha256 "a088ea303b0c9b65dae485edbba145d4f53e43445fd959a0b5100777961be789"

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
