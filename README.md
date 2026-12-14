# pathspeed

An internet speed test you run from your Mac terminal.

```console
$ pathspeed
Testing current connection...
Ping:     11 ms
Download: 575.1 Mbps
Upload:   492.3 Mbps
```

It is a small Bash script around `networkQuality`, the speed test built into macOS,
so there is nothing else to install and tests run against Apple's servers.

## Requirements

- macOS 12 or later (tested on macOS 26)

## Install

```bash
git clone git@github.com:liam-newberry/Path-Speedtest.git
cd Path-Speedtest
mkdir -p ~/.local/bin && ln -s "$PWD/pathspeed" ~/.local/bin/pathspeed
```

`~/.local/bin` must be on your `PATH`. If `pathspeed` is "command not found", run
this and open a new terminal:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
```

The install is a link to the cloned folder, so keep the folder. If you move it,
remove the link and create it again.

## Usage

```
pathspeed [wifi|ethernet] [seconds]
```

| Command | What it tests |
|---|---|
| `pathspeed` | Your current connection |
| `pathspeed wifi` | Wi-Fi only |
| `pathspeed ethernet` | Wired connection only |
| `pathspeed 10` | Current connection, longer test |
| `pathspeed wifi 2` | Wi-Fi, shorter test |

`seconds` is a whole number, 5 by default. It is the time budget for each
direction: the whole test stops after at most about twice that, and may finish
sooner. Very short tests tend to read low.

## Results

| Line | Meaning |
|---|---|
| Ping | Round-trip time on an idle connection. Lower is better. |
| Download | Speed from the internet to you, in megabits per second |
| Upload | Speed from you to the internet, in megabits per second |

Numbers can differ from other speed tests, which use other servers and methods.

## Good to know

- A test on a fast link can use hundreds of megabytes or more. Take care on a
  capped or mobile plan.
- `wifi` and `ethernet` pick the first matching network port that has an IP
  address. `ethernet` has not yet been tested with a real cable.

## Troubleshooting

| Message | Fix |
|---|---|
| `no active wifi connection` | Turn on Wi-Fi and join a network |
| `no active ethernet connection` | Plug in a cable |
| `test failed` | Check your connection, or try more seconds |

## Uninstall

```bash
rm ~/.local/bin/pathspeed
```

## Development

```bash
./test.sh
```

The test fakes the network tools, so it runs offline and uses no data.

## License

[MIT](LICENSE)
