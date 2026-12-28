# Deskflow — Wayland Clipboard

An unofficial compatibility build focused on restoring bidirectional clipboard sharing under GNOME Wayland and improving Windows/Linux workstation integration.

## About This Project

This is an unofficial compatibility build of Deskflow
for Ubuntu 26.04 and GNOME Wayland.

I started this project after encountering an issue with
bidirectional clipboard sharing between my Windows desktop
and Ubuntu laptop. With assistance from ChatGPT, I was able
to build Deskflow against a newer version of libportal and
get clipboard sharing working in both directions.

I decided to document the process and create an automated
build script in case someone else runs into the same problem.

## Acknowledgments

A big thank you to the Deskflow and libportal developers,
maintainers, and community contributors for their hard work.

This project does not modify the original application source
code. It simply provides an alternative build process for
a specific compatibility issue I encountered on my own hardware.

This is not an official Deskflow release, nor is it intended
to replace the upstream project.

- Deskflow: https://github.com/deskflow/deskflow
- libportal: https://github.com/flatpak/libportal

Hopefully, sharing this process saves someone else a few
hours of troubleshooting.

## Features and Improvements

- Bidirectional clipboard sharing between Windows and Ubuntu.
- Deskflow 1.27.0 built against libportal 0.11.0.
- Keyboard shortcuts for switching between computers.
- Optional programmable keyboard integration.
- Private libraries without replacing Ubuntu system libraries.
- Automated build and verification scripts.
- Docker-verified build environment.

## Tested Environment

| Component | Version |
|---|---|
| Linux distribution | Ubuntu 26.04 LTS |
| Desktop environment | GNOME 50.1 |
| Display protocol | Wayland |
| Deskflow | 1.27.0 |
| libportal | 0.11.0 |
| Host computer | Windows 11 |
| Client computer | Lenovo ThinkPad |

## Building from Source

Docker is optional and is not required to run Deskflow.

Clone this repository and enter the project directory:

```bash
git clone https://github.com/cshorr/deskflow-wayland-clipboard.git
cd deskflow-wayland-clipboard
```

Install the build dependencies:

```bash
./install-dependencies.sh
```

Build Deskflow and its private libportal dependency:

```bash
./build.sh
```

Verify the build:

```bash
QT_QPA_PLATFORM=offscreen LANG=C.UTF-8 ./verify.sh
```

Launch Deskflow:

```bash
./deskflow/build/bin/deskflow
```

Configure the application as a client or server as appropriate.
The tested configuration uses Windows as the server and Ubuntu
Wayland as the client.

When GNOME requests remote desktop permissions, allow remote
interaction and clipboard access.

## Docker Verification

Docker provides an isolated environment for testing the build
without relying on packages already installed on the host.

With Docker Engine and Buildx installed, run:

```bash
sudo docker build --progress=plain \
    -t deskflow-wayland-clipboard:test .
```

The Docker build automatically compiles both upstream projects
and runs the verification script.

## Test Results

| Test | Result |
|---|---|
| Clean Ubuntu Docker build | Passed |
| libportal version verification | Passed |
| Private library linkage | Passed |
| Clipboard API reference | Passed |
| Upstream unit tests | 30/30 passed |
| Windows to Ubuntu clipboard | Passed |
| Ubuntu to Windows clipboard | Passed |
| Reboot and reconnection | Passed |
| Keyboard switching shortcuts | Passed |
| Corsair K95 onboard G-key assignments | Passed |

Live clipboard and keyboard testing was performed on physical
hardware. Docker testing verifies compilation, library linkage,
and automated unit tests, not live Wayland desktop interaction.

## Keyboard Switching

The following Deskflow hotkeys were configured on the Windows
server:

- Ctrl+Alt+1: Switch to Ubuntu.
- Ctrl+Alt+2: Switch to Windows.

These shortcuts were also assigned to G1 and G2 on a Corsair
K95 keyboard using its onboard memory.

The assignments were verified with Corsair iCUE closed.

These are existing Deskflow and keyboard features, not
modifications to the upstream application.

## Known Limitations and Troubleshooting

### Intermittent Input Lockup

Occasional keyboard or mouse input lockups remain under
investigation.

Enabling the Deskflow option "Prevent this computer from going
to sleep" appeared to improve reliability during initial testing,
but did not permanently resolve the issue.

This setting may also affect normal power-saving behavior.

### Recovery Workaround

If keyboard or mouse input becomes unresponsive while switching
between computers, pressing Ctrl+Alt+Delete on the Windows host
and then cancelling the Windows security screen has restored
control during my testing.

This is a temporary recovery method, not a permanent fix.

### Shared Monitor Inputs

When using a monitor connected to both computers, verify that
the correct monitor input is selected after rebooting.

Deskflow switches keyboard and mouse control, not the physical
monitor input.

## Project Scope

This repository contains build automation and documentation.
It downloads the original upstream source code during the
build process.

No upstream application source code has been modified.

The upstream projects retain their respective copyrights
and licenses.

## Optional Desktop Launcher

After successfully building and verifying Deskflow, run:

```bash
./install-launcher.sh

```

The application will appear in the Ubuntu application menu as
"Deskflow - Wayland Clipboard".

The launcher does not enable automatic startup or replace
the standard Deskflow installation.

Keep the project directory in its original location after
installing the launcher.

To remove the launcher:

```bash
rm ~/.local/share/applications/org.deskflow.deskflow.desktop
```

## Upstream Licensing

The Deskflow and libportal source code remains subject to
the licenses provided by their respective upstream projects.

- Deskflow (GPL v2 license file): https://github.com/deskflow/deskflow
- libportal (LGPL v3 license file): https://github.com/flatpak/libportal

This repository does not redistribute compiled upstream
binaries or modified upstream source code.

## Repository License

The original build scripts and documentation in this repository
are released under the MIT License. See LICENSE for details.

This license does not apply to or override the licenses of
Deskflow, libportal, or their dependencies.
