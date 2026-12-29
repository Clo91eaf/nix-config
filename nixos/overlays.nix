{ ... }:
{
  nixpkgs.overlays = [
    (_final: prev: {
      # Upstream v0.1.1 still declares 0.1.0 in setup.py.
      npm-lockfile-fix = prev.npm-lockfile-fix.overridePythonAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            substituteInPlace setup.py \
              --replace-fail 'version="0.1.0"' 'version="${old.version}"'
          '';
      });
    })
  ];
}
