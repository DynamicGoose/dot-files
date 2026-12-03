{
  lib,
  pkgs,
  appimageTools,
  fetchurl,
}:
let
  pname = "dinox";
  version = "2.4.8";
  desktopFile = pkgs.copyPathToStore ./dinox.desktop;
in
appimageTools.wrapType2 {
  inherit pname version;

  src = fetchurl {
    url = "https://git.dinox.im/dinoxim/dinox/releases/download/v${version}/DinoX-2.4.8-x86_64.AppImage";
    hash = "sha256-ZzL5u/0glRj0vxBucA7p2aCiPjWAa49rRCHTwwG+/n4=";
  };

  extraInstallCommands = ''
    mkdir -p $out/share/applications/
    cp ${desktopFile} $out/share/applications/dinox.desktop
  '';

  meta = {
    description = "Secure XMPP messenger for Linux and Windows";
    homepage = "https://dinox.im/";
    downloadPage = "https://git.dinox.im/dinoxim/dinox/releases";
    license = lib.licenses.gpl3Only;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    maintainers = with lib.maintainers; [ dynamicgoose ];
    platforms = [ "x86_64-linux" ];
  };
}
