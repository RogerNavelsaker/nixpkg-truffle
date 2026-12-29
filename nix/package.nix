{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "truffle";
  version = "0.1.0-d8bbc4dd";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "truffle";
    rev = "d8bbc4dddb255f0b3636025c16c14dbfd40b030c";
    hash = "sha256-eFdiLtezsFBtzkzI0dMayCy8ME53nwkn2ETr0H7m5tc=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-kzYau2Y21LX2NAgb5oBKaPcPdyec9Zj6Htb6OpUW050=";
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
