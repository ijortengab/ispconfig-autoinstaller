#!/bin/bash

rcm-plugin extends --plugin-parent-name=debian12 "$@"

rcm-plugin run-parent-method "$@"
