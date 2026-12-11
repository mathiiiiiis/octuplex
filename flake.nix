{
  description = "dev env for octuplex";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/aa994752b26810444f71141fd14eb427c0748824";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        config.android_sdk.accept_license = true;
      };

      androidComposition = pkgs.androidenv.composeAndroidPackages {
        platformVersions = [ "36" ];
        buildToolsVersions = [
          "35.0.0"
          "36.0.0"
        ];
        includeNDK = true;
        ndkVersions = [ "28.2.13676358" ];
        includeEmulator = false;
        includeSystemImages = false;
        extraLicenses = [
          "android-sdk-preview-license"
          "android-googletv-license"
          "android-sdk-arm-dbt-license"
          "google-gdk-license"
          "intel-android-extra-license"
          "intel-android-sysimage-license"
          "mips-android-sysimage-license"
        ];
      };
      androidSdk = androidComposition.androidsdk;
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          pkgs.flutter350
          pkgs.jdk21
          androidSdk

          pkgs.pkg-config
          pkgs.cmake
          pkgs.ninja
          pkgs.clang
          pkgs.gtk3
          pkgs.libsysprof-capture
          pkgs.pcre2
          pkgs.fish
        ];

        ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
        ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
        JAVA_HOME = "${pkgs.jdk21}";

        shellHook = ''
          export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"
          export FLUTTER_ROOT="$(dirname "$(dirname "$(readlink -f "$(command -v flutter)")")")"
          dart --disable-analytics >/dev/null 2>&1 || true
          flutter config --no-analytics >/dev/null 2>&1 || true

          if [[ $- == *i* && -z ''${IN_OCTUPLEX_SHELL:-} ]]; then
            export IN_OCTUPLEX_SHELL=1
            export SHELL="$(command -v fish)"
            exec fish
          fi
        '';
      };
    };
}
