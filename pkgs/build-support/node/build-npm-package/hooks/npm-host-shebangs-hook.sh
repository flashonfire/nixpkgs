# shellcheck shell=bash

# Shebangs patched for building point to the build platform interpreters when cross compiling
npmHostShebangsHook() {
    if [ -d "$out/lib/node_modules" ]; then
        patchShebangs --host --update "$out/lib/node_modules"
    fi
}

postInstallHooks+=(npmHostShebangsHook)
