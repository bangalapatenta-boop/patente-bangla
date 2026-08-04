# Patente Bangla — Cloud APK Build

This package can build the APK automatically on GitHub. Your PC does not need to stay on after the files are uploaded.

## Steps

1. Create a new GitHub repository named `patente-bangla`.
2. Upload every file and folder from this package, including the hidden `.github` folder.
3. Open the repository's **Actions** tab.
4. Select **Build Android APK**.
5. Click **Run workflow**.
6. When the build finishes, open the completed workflow.
7. Under **Artifacts**, download **Patente-Bangla-APK**.
8. Extract it and install `app-release.apk` on your Android phone.

The workflow also runs automatically whenever code is pushed to the `main` branch.
