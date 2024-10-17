{
  description = "Development environment for Python";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
  };

  outputs = {
    self,
    nixpkgs,
    ...
  }: let
    system = "x86_64-linux";
  in {
    devShells."${system}".default = let
      pkgs = import nixpkgs {
        inherit system;
      };
			pythonPackages = pkgs.python311Packages;
    in
      pkgs.mkShell {
				name = "impurePythonEnv";
				venvDir = "./.venv";
        buildInputs = [
					# Prerequisites, like python itself, venv 
					pythonPackages.python
					# For init magic
					pythonPackages.venvShellHook

					# Packages we want
					pythonPackages.pyyaml
        ];
				
				postVenvCreation = ''
					unset SOURCE_DATE_EPOCH
					pip install -r requirements.txt
				'';

				# This is optional and can be left out to run pip manually.
				postShellHook = ''
					# allow pip to install wheels
					unset SOURCE_DATE_EPOCH
				'';

				shellHook = ''
					exec zsh
				'';
      };
  };
}
