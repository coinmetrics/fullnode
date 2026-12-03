{ buildGoModule, fetchFromGitHub }:
buildGoModule rec {
  pname = "geth";
  version = "1.17.11";

  src = fetchFromGitHub {
    owner = "ethereum";
    repo = "go-ethereum";
    rev = "v${version}";
    hash = "sha256-0RFIawnGas1UUgZ6PlLAuQ4fnKuzuh+hoUBbsqjlfRc=";
  };

  proxyVendor = true;
  vendorHash = "sha256-OUrjDuHqAReKTue35JXOfAx/y8cTEvQSXSrhuGSADnE=";

  subPackages = [
    "cmd/geth"
  ];

  # https://github.com/ethereum/go-ethereum/blob/ea9e62ca3db5c33aa7438ebf39c189afd53c6bf8/build/ci.go#L212
  tags = [ "urfave_cli_no_docs" ];
}
