{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "truffle";
  version = "0.1.0-964e8f30";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "truffle";
    rev = "964e8f3029875f75ee0b228a6d59dd9897a28da8";
    hash = "sha256-yxu9Uo+2KEPVgZY4hlcEpNMSRidvwEs2hfirgeTd6k8=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-wQHFdILVUoFQxdPEGmbENCddlq0CMZJ1tJAcMNv+zpQ=";
    };
  };

  defaultFeatures = false;
  cargoBuildFlags = [ "--bin=truffle" ];
  nativeBuildInputs = [ installShellFiles pkg-config ];
  buildInputs = [ zstd ];

  postInstall = ''
    installShellCompletion --cmd truffle \
      --bash <($out/bin/truffle completions bash) \
      --zsh <($out/bin/truffle completions zsh) \
      --fish <($out/bin/truffle completions fish)
  '';

  meta = with lib; {
    description = "Lexical and semantic search over local knowledge bases";
    homepage = "https://github.com/RogerNavelsaker/truffle";
    license = licenses.mit;
    mainProgram = "truffle";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
