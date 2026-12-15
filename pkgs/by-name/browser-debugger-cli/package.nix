{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage {
  pname = "browser-debugger-cli";
  version = "0.23.0";

  src = fetchFromGitHub {
    owner = "szymdzum";
    repo = "browser-debugger-cli";
    rev = "e68aaee0952d6da63f91e9f590f5ec981c3c4c1e";
    hash = "sha256-6/rce1WZKWEqXdUK1k6yhg2uNuqo/EPLdco2lusL4rc=";
  };

  npmDepsHash = "sha256-FBuNut6dqM6dGnOXQU1CIN7H08YQCzSrHjl9vWsgUsE=";

  meta = {
    description = "Drive and debug a real browser from the shell, built for coding agents";
    homepage = "https://github.com/szymdzum/browser-debugger-cli";
    license = lib.licenses.mit;
    mainProgram = "bdg";
    platforms = lib.platforms.linux;
  };
}
