# fledge-plugin-uuid

Generate UUIDs and random identifiers from the terminal.

## Install

```bash
fledge plugins install corvid-agent/fledge-plugin-uuid
```

## Usage

```bash
fledge uuid <command> [options]
```

## Commands

| Command | Description |
|---------|-------------|
| `v4 [--count N] [--upper]` | Generate random UUID v4 |
| `nano [--length N] [--count N]` | Generate nanoid-style short ID (default length: 21) |
| `hex [--length N] [--count N]` | Generate random hex string (default length: 32) |
| `timestamp` | Generate timestamp-based ID (milliseconds since epoch) |

## Examples

```bash
fledge uuid v4
fledge uuid v4 --count 5 --upper
fledge uuid nano --length 12
fledge uuid hex --length 16 --count 3
fledge uuid timestamp
```

## License

MIT
