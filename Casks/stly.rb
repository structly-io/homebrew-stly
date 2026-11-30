cask "stly" do
  version "0.1.91"
  sha256 "367a5e7d5c4a171e4af9f76a67352371a4fdf762525eaaed87b2e4255b0755a5"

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
