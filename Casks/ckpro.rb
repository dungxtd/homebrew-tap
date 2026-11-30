# Written by ckpro's own release workflow (dungxtd/ckpro), not this tap's
# publish-release: it rewrites `version` and the four `sha256` values (by
# their keys) after each release, and the installers stay on ckpro's
# releases (macOS DMGs and Linux AppImages); keep this structure.
cask "ckpro" do
  version "0.3.6"
  sha256 arm:          "3e95970dafd4eac439cbc18a2e2e8bbd82190dda8facbd938d4921953c73d23b",
         intel:        "c70d6ce0c64f524b735246ce4260a46da99f6409780958c3a8c461c664e23fa3",
         arm64_linux:  "72b0fa1774c4175f3a0e54a19b5c0a2a2c2b484ba44f9d91f735c92e14b08bce",
         x86_64_linux: "c9b43cda524f95ea7cfa8ff7f0d2b34d49e572e7bde4b616ac90cf5708bb5b32"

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
