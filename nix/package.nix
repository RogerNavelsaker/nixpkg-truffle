{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "truffle";
  version = "0.1.0-cfa1fed";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "truffle";
    rev = "cfa1fed2bfb5c3c7f74398d2ae2c3dad02d30d89";
    hash = "sha256-Wf2JwA2rUrBL2lcIF5uNNtxWugooIFy3J/GkrLWJRyA=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
