#!/bin/bash

curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

sdk install java 17.0.20-sapmchn
sdk install java 25.0.3-jbr

sdk install java 26.0.2-amzn
sdk default java 26.0.2-amzn
