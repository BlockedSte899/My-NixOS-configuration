{ appimageTools, fetchurl, ... }:

let
  pname = "viber";
  version = "29.7.0.15";
  src = fetchurl {
    url = "https://download.cdn.viber.com/desktop/Linux/viber.AppImage";
    hash = "sha256-qCvH2LyBiRjCC1pNxtnZRDPI11ovD6RjdmXgKzhGKkg=";
  };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -Dm444 ${contents}/com.viber.Viber.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/com.viber.Viber.desktop
    cp -r ${contents}/usr/share/icons $out/share
  '';
}
