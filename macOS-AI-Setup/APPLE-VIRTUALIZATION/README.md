# Apple Virtualization Framework – Linux VM (100GB)

in this manual, we are going to be talking about how to create Apple VM Framework
instances (particularly gentoo)....... blah blah blah whatever



- `brew install cirruslabs/cli/tart`

- `curl -L -o gentoo.iso "https://distfiles.gentoo.org/releases/arm64/autobuilds/$(curl -s https://distfiles.gentoo.org/releases/arm64/autobuilds/latest-install-arm64-minimal.txt | grep -v '^#' | awk '{print $1}')"`


- `tart create --linux --disk-size 100 gentoo-vm`


- `tart set gentoo-vm --cpu 4 --memory 8192`


- `tart get gentoo-vm`


- `tart run gentoo-vm --disk gentoo.iso`


- `tart run gentoo-vm`


- `ssh <your-user>@$(tart ip gentoo-vm)`


- `df -h /`


- `tart stop gentoo-vm`
