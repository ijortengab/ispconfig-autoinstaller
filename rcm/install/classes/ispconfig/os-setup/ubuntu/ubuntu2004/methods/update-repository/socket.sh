#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-static-method --class=os-setup/ubuntu/ubuntu2004 --method=update-repository
