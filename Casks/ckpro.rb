# Written by ckpro's own release workflow (dungxtd/ckpro), not this tap's
# publish-release: it rewrites `version` and the four `sha256` values (by
# their keys) after each release, and the installers stay on ckpro's
# releases (macOS DMGs and Linux AppImages); keep this structure.
cask "ckpro" do
  version "0.3.7"
  sha256 arm:          "b4db142932d2b53266e755e11bc79dd2c0bb4feb7ef58fd9650276ccb6845387",
         intel:        "004e8bc2a15bc1126e423c27b988fc34f8ff41bfb9b9baaaa9650badd033473d",
         arm64_linux:  "62d5d374cb5563713af6615e0ed17a6644c57e11a6dddc7be22f9038e934848f",
         x86_64_linux: "d1ba6ec7cfd1821fa0658b5eff913e4df097e2cdf7fa20ce870d7d1f1b7d81a4"

  on_macos do
    on_arm do
      url "https://github.com/dungxtd/ckpro/releases/download/v#{version}/ckpro_#{version}_macos-arm64.dmg"
    end
    on_intel do
      url "https://github.com/dungxtd/ckpro/releases/download/v#{version}/ckpro_#{version}_macos-x64.dmg"
    end

    app "CKPro.app"

    # Ad-hoc signed (no Developer ID or notarization yet): Gatekeeper would
    # refuse it as damaged on first open, so the quarantine flag goes on install
    postflight_steps do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/CKPro.app"]
    end

    # The app's database, kubeconfigs and logs, in ckpro (dev.ckpro.app up
    # to 0.3); its Docker containers stay (remove them with
    # `docker compose -p ckpro down`)
    zap trash: [
      "~/Library/Application Support/ckpro",
      "~/Library/Application Support/dev.ckpro.app",
      "~/Library/Caches/dev.ckpro.app",
      "~/Library/Caches/dev.ckpro.CKPro",
      "~/Library/HTTPStorages/dev.ckpro.CKPro",
      "~/Library/Logs/dev.ckpro.app",
      "~/Library/Preferences/dev.ckpro.app.plist",
      "~/Library/Preferences/dev.ckpro.CKPro.plist",
      "~/Library/Saved Application State/dev.ckpro.CKPro.savedState",
      "~/Library/WebKit/dev.ckpro.app",
      "~/Library/WebKit/dev.ckpro.CKPro",
    ]
  end
  on_linux do
    on_arm do
      url "https://github.com/dungxtd/ckpro/releases/download/v#{version}/ckpro_#{version}_linux-arm64.AppImage"

      app_image "ckpro_#{version}_linux-arm64.AppImage", target: "ckpro.AppImage"
    end
    on_intel do
      url "https://github.com/dungxtd/ckpro/releases/download/v#{version}/ckpro_#{version}_linux-x64.AppImage"

      app_image "ckpro_#{version}_linux-x64.AppImage", target: "ckpro.AppImage"
    end

    # The app's database, kubeconfigs and logs, in ckpro (dev.ckpro.app up
    # to 0.3); its Docker containers stay
    zap trash: [
      "~/.cache/dev.ckpro.app",
      "~/.config/dev.ckpro.app",
      "~/.local/share/ckpro",
      "~/.local/share/dev.ckpro.app",
    ]
  end

  name "CKPro"
  desc "Practice the CKA, CKAD and CKS exams on local Kubernetes clusters"
  homepage "https://github.com/dungxtd/ckpro"
end
