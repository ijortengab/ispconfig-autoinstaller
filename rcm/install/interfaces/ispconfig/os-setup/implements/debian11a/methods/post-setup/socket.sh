#!/bin/bash

rcm-plugin extends --plugin-parent-name=debian11 "$@"

rcm-plugin run-parent-method "$@"
