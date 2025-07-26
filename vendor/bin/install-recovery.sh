#!/vendor/bin/sh
if ! applypatch --check EMMC:/dev/block/bootdevice/by-name/recovery:100663296:70e345b2743249b010d3c10bd5a5af61dff839ec; then
  applypatch  \
          --patch /vendor/recovery-from-boot.p \
          --source EMMC:/dev/block/bootdevice/by-name/boot:100663296:62da0f8c7e8b9e97c36f40aa5e06f359c471eb6a \
          --target EMMC:/dev/block/bootdevice/by-name/recovery:100663296:70e345b2743249b010d3c10bd5a5af61dff839ec && \
      log -t recovery "Installing new oppo recovery image: succeeded" && \
      setprop ro.boot.recovery.updated true || \
      log -t recovery "Installing new oppo recovery image: failed" && \
      setprop ro.boot.recovery.updated false
else
  log -t recovery "Recovery image already installed"
  setprop ro.boot.recovery.updated true
fi
