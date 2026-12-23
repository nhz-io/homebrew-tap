cask "ramvault" do
  version "0.1.0"
  sha256 "2c2dbf08b806839fae943c8882fc3340e931c178f1f1a6b2d552adfc927b4422"

  url "https://github.com/nhz-io/ramvault/releases/download/v#{version}/ramvault-v#{version}-aarch64-apple-darwin.tar.gz"
  name "ramvault"
  desc "In-memory filesystem for short-lived credentials that ejects itself when idle"
  homepage "https://github.com/nhz-io/ramvault"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on cask: "macfuse"
  depends_on macos: :sonoma

  binary "ramvault"

  # The binary has no signature, thus Gatekeeper stops it after a download. Nothing else to set up:
  # `ramvault unlock` starts the vault on demand (launchd job outside ~/Library/LaunchAgents).
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/ramvault"]
  end

  uninstall launchctl: "io.nhz.ramvault"

  # ~/.config/ramvault (your config and profiles) is left alone.
  zap trash: [
    "~/Library/Application Support/ramvault",
    "~/Library/Logs/ramvault.err.log",
    "~/Library/Logs/ramvault.log",
    "~/Library/Logs/ramvault.log.1",
  ]
end
