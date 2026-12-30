{
  fetchurl,
  lib,
  python3,
  runCommand,
}:

let
  modelRevision = "eb4e0a4a37c0b4a73b51e321c851ced7d48d9fe2";
  modelArchive = fetchurl {
    url = "https://huggingface.co/afirelily/Phono-P2C/resolve/${modelRevision}/models/phono-model-beta01-rvq96-3.zip";
    hash = "sha256-ES9jj/EsZ7o0UkfHdirFPqJVHHpaLw9GlMSjmgMouqY=";
  };
in
runCommand "phono-model-beta01-rvq96-3"
  {
    passthru = {
      inherit modelRevision;
    };

    meta = {
      description = "Phono 3.0 pinyin-to-Chinese model package";
      homepage = "https://huggingface.co/afirelily/Phono-P2C";
      license = lib.licenses.cc-by-nc-40;
      platforms = lib.platforms.all;
    };
  }
  ''
    mkdir -p "$out"
    ${lib.getExe python3} -m zipfile -e ${modelArchive} "$out"
    test -f "$out/manifest.json"
  ''
