# REA in GitHub Codespaces

This repository includes a Codespaces environment for running REA on a remote Linux machine.

## Create the cloud workspace

1. Open this repository on GitHub.
2. Select the `upstream-sync-2026-12-23` branch.
3. Open the **Code** menu, choose **Codespaces**, then create a codespace on this branch.
4. Choose a 4-core machine if available for Android APK analysis. On GitHub Free, the included 120 core-hours are consumed at four core-hours per active hour on a 4-core machine.
5. Wait for the first setup to finish. It installs REA 7.1.0, Java 21, and the pinned JADX engine.

## Keep reference files private

Upload an APK into the Codespace workspace using its file explorer. Keep it outside Git tracking and do not commit it or upload it to this public repository. Only analyze apps you are authorized to inspect. REA's static Android analysis does not establish runtime behavior or authenticity.

## Run an Android package inspection

Open a new terminal after setup, then run:

```bash
rea inspect-android-package "/workspaces/rea/Example.apk" --detail complete --json > "$HOME/android-analysis.json"
```

Replace the example path with the actual file path shown in the Codespace. The report is written to your Codespace home directory, not the public repository. Review the report before sharing it; it may contain application-derived information.

## Usage and shutdown

Stop the Codespace when finished. Its files are preserved when stopped, but active compute time and stored workspace data count toward GitHub's free monthly allowances. Delete the Codespace when you no longer need its stored files.
