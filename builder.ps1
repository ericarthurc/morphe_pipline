$apk_paths = @(
    ".\com.google.android.youtube_20.40.45.apk",
    ".\com.google.android.apps.youtube.music_8.40.54.apk"
)

$cli = ".\morphe-cli-1.3.0-all.jar"
$patches = ".\patches-1.13.0-dev.15.mpp"

$apk_paths | ForEach-Object -Parallel {
    java -jar $($using:cli) patch -p $($using:patches) --keystore=morphe.keystore --temporary-files-path=".\tmp\$($_)\" --keystore-entry-alias='Key' $_
}
