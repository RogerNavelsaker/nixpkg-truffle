{ fetchFromGitHub, installShellFiles, lib, pkg-config, rustPlatform, zstd }:

rustPlatform.buildRustPackage rec {
  pname = "truffle";
  version = "0.1.0-f11dcfcb";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "truffle";
    rev = "f11dcfcb08af82af1ba67c3198149a6d6d8c85c1";
    hash = "sha256-QEcXqcQvooVmLtCASpeo5VP0saD9oMguQblxrYnquDY=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-o0r/pJEFKz7q5sXeyHDEGBz3n71ZGtNLCXYil/vImSM=";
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
