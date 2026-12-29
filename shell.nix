let
  sources = import ./npins;
  pkgs = import sources.nixpkgs { };

  check = pkgs.writeShellApplication {
    name = "check";
    text = ''
      npm ci --silent
      npm run check
      npm run format:check
      npm run lint
    '';
  };

  fix = pkgs.writeShellApplication {
    name = "fix";
    text = ''
      npm ci --silent
      npm run format
      npm run lint:fix || true
    '';
  };

  run-tests = pkgs.writeShellApplication {
    name = "run-tests";
    text = ''
      npm ci --silent
      npm run test
    '';
  };

  build = pkgs.writeShellApplication {
    name = "build";
    text = ''
      npm ci --silent
      npm run build
    '';
  };
in
pkgs.mkShell {
  buildInputs = [
    pkgs.nodejs_24
    pkgs.chromium
    check
    fix
    run-tests
    build
  ];

  shellHook = ''
    export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
    export PUPPETEER_EXECUTABLE_PATH=${pkgs.chromium}/bin/chromium
  '';
}
