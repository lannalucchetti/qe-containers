# qe-containers

To build: `apptainer build --fakeroot --sandbox ./qe_vanilla qe_vanilla.def (or `apptainer build --fakeroot qe_vanilla.sif qe_vanilla.def` for a non-writable container that's a single "sif" file)

Currently, it is installing QE in SOURCE_DIR=/opt/src

To run inside the container: `apptainer shell --writable --fakeroot ./qe_vanilla`. `--fakeroot` is only needed if you need to run commands that require `sudo` inside the container, for example `apt install`. `--writable` only works with sandbox container, not with a `.sif` file, and is needed if you want to make any changes while inside the container (otherwise you'll get an error about a read-only filesystem).

TODO:
- Support MPI (in progress) - vanilla container now runs pw.x but not in parallel, despite the parallel environment being recognized. Need to check the libraries/dependencies (currently are the same 2 as the ollsoc def file)
- figure out differences between `make` and `cmake` build process


## Apptainer setup on linux 
(this fixes regular terminal not running container commands like pycharm terminal does)
Need to create an apparmor profile to allow creation of sandbox containers.  
Run in console:  
```
sudo tee /etc/apparmor.d/apptainer << 'EOF'
# Permit unprivileged user namespace creation for apptainer starter
abi <abi/4.0>,
include <tunables/global>
profile apptainer /usr/bin/apptainer{,-suid}
    flags=(unconfined) {
  userns,
  # Site-specific additions and overrides. See local/README for details.
  include if exists <local/apptainer>
}
EOF
# Permit unprivileged user namespace creation for apptainer starter
abi <abi/4.0>,
include <tunables/global>
profile apptainer /usr/bin/apptainer{,-suid}
    flags=(unconfined) {
  userns,
  # Site-specific additions and overrides. See local/README for details.
  include if exists <local/apptainer>
}

```
and then  
```
sudo systemctl reload apparmor
```