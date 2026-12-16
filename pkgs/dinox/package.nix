{
  lib,
  appimageTools,
  fetchurl,
}:
let
  pname = "dinox";
  version = "2.4.9";
  src = fetchurl {
    url = "https://git.dinox.im/dinoxim/dinox/releases/download/v${version}/DinoX-${version}-x86_64.AppImage";
    hash = "sha256-/39c7RALIPqx3NiypgfQinjnqagdsU8qF0HMRmB/g4U=";
  };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    mkdir -p $out/share/applications/
    cp ${contents}/im.dinox.dinox.desktop $out/share/applications/dinox.desktop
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
