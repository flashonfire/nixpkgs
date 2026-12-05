{
  lib,
  stdenvNoCC,
  makeSetupHook,
  installShellFiles,
  makeWrapper,
  nodejs,
  jq,
}:

makeSetupHook {
  name = "nodejs-install-executables";
  propagatedBuildInputs = [
    installShellFiles
    makeWrapper
  ];
  substitutions = {
    # When cross compiling `nodejs` is the build platform's, prefer the one in the host inputs
    hostNode =
      if stdenvNoCC.hostPlatform == stdenvNoCC.targetPlatform then
        "${nodejs}/bin/node"
      else
        ''"$(PATH="''${HOST_PATH-}" type -P node || echo ${nodejs}/bin/node)"'';
    jq = "${jq}/bin/jq";
  };
  meta.license = lib.licenses.mit;
} ./hook.sh
