{ buildGoModule, fetchFromGitHub }:
buildGoModule rec {
  pname = "geth";
  version = "1.17.12";

  src = fetchFromGitHub {
    owner = "ethereum";
    repo = "go-ethereum";
    rev = "v${version}";
    hash = "sha256-NuOasPNJNLA3wi6seJtY9vwOxCTDlrbRZvcsRi0lHes=";
  };

  proxyVendor = true;
  vendorHash = "sha256-cl9ic7mBLDKipaJ9/BNO0W+RC+Lr0MD2yD3+/9CPASA=";

  subPackages = [
    "cmd/geth"
  ];

  # https://github.com/ethereum/go-ethereum/blob/ea9e62ca3db5c33aa7438ebf39c189afd53c6bf8/build/ci.go#L212
  tags = [ "urfave_cli_no_docs" ];
}
