# SPDX-License-Identifier: Apache-2.0

# Configure a Host with this name in your ~/.ssh/config
REMOTE_HOST = upkie

# Path to the upkie directory on your robot
REMOTE_PATH = src/pinker_balancer

# Help snippet adapted from:
# http://marmelab.com/blog/2016/02/29/auto-documented-makefile.html
help:
	@echo "Host targets:\n"
	@grep -P '^[a-zA-Z0-9_-]+:.*? ## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "    \033[36m%-24s\033[0m %s\n", $$1, $$2}'
	@echo "\nRobot targets:\n"
	@grep -P '^[a-zA-Z0-9_-]+:.*?### .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?### "}; {printf "    \033[36m%-24s\033[0m %s\n", $$1, $$2}'
	@echo ""  # manicure

# We expect an "upkie" host in the SSH config
upload:  ## upload agent to the robot
	rsync -Lrtu --delete-after \
		--exclude .pixi \
		--exclude cache/ \
		--progress \
		$(CURDIR)/ $(REMOTE_HOST):$(REMOTE_PATH)/

run_agent:  ### run agent
	pixi run agent
