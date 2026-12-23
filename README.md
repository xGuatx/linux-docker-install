# Linux Docker Installation Script

Installs Docker Engine and the Docker Compose plugin from Docker's official apt repository.

## Supported Distributions

- **Debian** and **Ubuntu** (releases that Docker still publishes packages for)
- **Kali** and other Debian derivatives (Debian Bookworm packages, unless the system sets `DEBIAN_CODENAME`)
- Ubuntu derivatives that set `UBUNTU_CODENAME` (Linux Mint, Pop!_OS...)

Other distributions (Fedora, CentOS, Arch...) are not supported: the script stops without changing anything.
See the [official instructions](https://docs.docker.com/engine/install/).

## Prerequisites

- sudo access
- Internet connection
- systemd

## Usage

```bash
chmod +x dockerInstall.sh
./dockerInstall.sh
```

The script has no options. It calls `sudo` itself.

## What the Script Does

1. Picks the Docker repository that matches the distribution
2. Installs `ca-certificates` and `curl`
3. Adds Docker's official GPG key in `/etc/apt/keyrings/docker.asc`
4. Adds the repository in `/etc/apt/sources.list.d/docker.list`
5. Installs `docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-buildx-plugin` and `docker-compose-plugin`
6. Starts Docker and enables it at boot

It stops at the first error.

## After the Installation

```bash
docker --version
docker compose version
sudo docker run hello-world
```

To use Docker without `sudo` (the script does not do it, because members of the `docker` group have root-equivalent access):

```bash
sudo usermod -aG docker $USER
# then log out and log in again
```

## Uninstallation

```bash
sudo apt-get purge docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo rm /etc/apt/sources.list.d/docker.list /etc/apt/keyrings/docker.asc

# Remove all Docker data (images, containers, volumes)
sudo rm -rf /var/lib/docker /var/lib/containerd
```

## Troubleshooting

```bash
sudo systemctl status docker
sudo journalctl -u docker
```

## License

MIT License - See LICENSE file for details.
