{
  lib,
  buildNpmPackage,
  fetchurl,
  runCommand,
}:

let
  version = "0.10.17";

  tarball = fetchurl {
    url = "https://registry.npmjs.org/@testmuai/kane-cli/-/kane-cli-${version}.tgz";
    hash = "sha256-ImRi0fhqRz/XecBxpmZDYcwldWcHg9YHyaXzW1nyBQU=";
  };
in
buildNpmPackage {
  pname = "kane-cli";
  inherit version;

  # The CLI is shipped prebuilt on npm; its source is not in the GitHub
  # repository. Pair the published tarball with a lockfile generated from it.
  src = runCommand "kane-cli-${version}-source" { } ''
    mkdir -p $out
    tar --strip-components=1 -xzf ${tarball} -C $out
    cp ${./package-lock.json} $out/package-lock.json
  '';

  npmDepsHash = "sha256-95/mvOdAce9PbXwS5aRhJTUDj6s+UYZoKmKkR1/WJ+k=";

  dontNpmBuild = true;

  postInstall = ''
    # The platform packages chmod their binaries in a postinstall script,
    # which npm skips in the sandbox.
    find $out/lib/node_modules/@testmuai/kane-cli/node_modules \
      -path '*/bin/*' -type f \
      \( -name node -o -name v16-runner -o -name assurance-agent \) \
      -exec chmod +x {} \;
  '';

  meta = {
    description = "Run natural language browser tests with TestMu AI (formerly LambdaTest)";
    homepage = "https://www.testmuai.com/kane-cli";
    license = lib.licenses.asl20;
    mainProgram = "kane-cli";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = lib.platforms.linux;
  };
}
