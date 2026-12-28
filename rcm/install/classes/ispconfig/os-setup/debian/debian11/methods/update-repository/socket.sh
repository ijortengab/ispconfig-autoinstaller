#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-static-method --class=os-setup/debian/debian11 --method=update-repository
