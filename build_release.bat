call flutter clean
call flutter build apk --release
call cd build/app/outputs/apk/release/
call ren app-release.apk vendor_app.apk
call explorer .
