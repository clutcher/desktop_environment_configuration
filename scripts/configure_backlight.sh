#!/bin/bash

sudo apt install -y acpid acpi-support brightnessctl

systemctl enable acpid
