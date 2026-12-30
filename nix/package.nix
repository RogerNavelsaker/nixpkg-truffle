{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "truffle";
  version = "0.1.0-4753fb85";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "truffle";
    rev = "4753fb856cac1a8e46c9242bbd699e9460ef2da2";
    hash = "sha256-aAyYD9npD0p33DN28Z5nV+JqgY0zNr4yDEBkgeTjpIs=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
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
