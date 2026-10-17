#!/bin/bash

rcm-plugin extends --plugin-parent-name=base "$@"

rcm-plugin run-parent-method "$@"
