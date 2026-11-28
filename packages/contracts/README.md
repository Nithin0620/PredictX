# @predictx/contracts

Foundry workspace for **PredictX Lite** on **Base Sepolia**.

The full AMM/LP/oracle/dispute contracts were removed from the Lite branch. The Lite protocol is:

- `PredictXMarket.sol` — parimutuel YES/NO pools, resolution, pro-rata claims
- `PredictXFactory.sol` — market registry
- `PredictXTypes.sol` — shared outcome enum
- `MockUSDC.sol` — 6-decimal test collateral
- `DevUSDC.sol` — thirdweb CLI deployable alias for MockUSDC
- `script/DeployLite.s.sol` — deploy MockUSDC and the factory

## Prerequisites

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
# make sure ~/.foundry/bin is on PATH
```

## Install dependencies

```bash
pnpm contracts:deps
# or, from this directory:
forge install foundry-rs/forge-std@v1.17.0 --no-git --shallow
forge install OpenZeppelin/openzeppelin-contracts@v5.7.0 --no-git --shallow
```

## Commands

```bash
forge build
forge test
forge fmt --check
forge fmt
forge snapshot
forge coverage --report summary
```

Via the workspace:

```bash
pnpm --filter @predictx/contracts build
pnpm --filter @predictx/contracts test
```

Coverage is 100% for lines, statements, branches, and functions in the three Lite source contracts.
`script/DeployLite.s.sol` is exercised by the local deployment flow, not by unit tests.

## thirdweb CLI deployment

Run from this directory so the Foundry project is detected:

```bash
read -srp 'thirdweb secret: ' TW_SECRET; echo
export PATH="$HOME/.foundry/bin:$PATH"
pnpm dlx thirdweb deploy -k "$TW_SECRET"
```

Deploy `DevUSDC` first with `initialOwner` set to your wallet. Then deploy `PredictXFactory` with
`collateral_` set to the `DevUSDC` address. The CLI skips `MockUSDC` because its name contains
`mock`, and it requires IPFS bytecode metadata, which `foundry.toml` now enables.

## Trust model

- The resolver is trusted and can resolve only after the deadline.
- Winners split the entire pool pro-rata; rounding dust stays in the market.
- There is no admin withdrawal, upgrade path, oracle, or dispute mechanism.
- Testnet only. Mock USDC has no real value.

## Local chain

```bash
# terminal 1 — deterministic Anvil accounts on chain id 31337
pnpm chain

# terminal 2 — deploy MockUSDC and PredictXFactory
pnpm deploy:local
```

Anvil account #0 is the default deployer for local runs. Override with `PRIVATE_KEY`.

## Layout

```text
packages/contracts/
├── foundry.toml
├── src/
│   ├── MockUSDC.sol
│   ├── PredictXFactory.sol
│   ├── PredictXMarket.sol
│   └── PredictXTypes.sol
├── test/
│   ├── MockUSDC.t.sol
│   ├── PredictXFactory.t.sol
│   └── PredictXMarket.t.sol
├── script/
│   └── DeployLite.s.sol
└── lib/          # dependencies (git-ignored; restore with `pnpm contracts:deps`)
```

## Remappings

- `@openzeppelin/contracts/` → `lib/openzeppelin-contracts/contracts/`
- `forge-std/` → `lib/forge-std/src/`
