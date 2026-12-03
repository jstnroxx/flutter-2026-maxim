# Level 1
version: 1.0.0+1 means that the version seen by users is going to be 1.0.0 and
the build number is +1, the one that is required by the store and must
be bumped up on every upload.

# Level 2
I've decided not to back up the upload-keystore.jks file because it
is just a practice work.

If your keystore file and key.properties were committed to a 
repository alongside your applicationId, anyone with access can 
build, sign, and distribute malicious updates disguised as your 
official app.

Google Play App Signing separates the key Google uses to sign the 
final APK for end users (App Signing Key) from the key you use to 
sign your App Bundle when uploading to the Play Console (Upload Key).

To completely erase key.properties (and your .jks file) from every 
commit in history, use git filter-repo (the modern replacement for 
git filter-branch) followed by a force push.

# Level 3
fromEnvironment evaluates values strictly at compile time via 
--dart-define flags. Those values are baked directly into the 
compiled binary as immutable constants and cannot be modified 
while the app is running.

# Level 5
app-arm64-v8a-release.apk size is 17.1 MB.
