{
  fetchurl,
  lib,
  python3,
  runCommand,
}:

let
  modelRevision = "eb4e0a4a37c0b4a73b51e321c851ced7d48d9fe2";
  dictionaryArchive = fetchurl {
    url = "https://huggingface.co/afirelily/Phono-P2C/resolve/${modelRevision}/dictionaries/phono-dict-base-v3-3.zip";
    hash = "sha256-71N5j5Z1Rwd4AKJkJzcxtkBr+2MvNRT3qWtAgxKRY40=";
  };
in
runCommand "phono-dictionary-base-v3-3"
  {
    passthru = {
      inherit modelRevision;
    };

    meta = {
      description = "Phono 1.0 base dictionary package";
      homepage = "https://huggingface.co/afirelily/Phono-P2C";
      license = lib.licenses.gpl3Only;
      platforms = lib.platforms.all;
    };
  }
  ''
    mkdir -p "$out"
    ${lib.getExe python3} -m zipfile -e ${dictionaryArchive} "$out"
    test -f "$out/manifest.json"
  ''
