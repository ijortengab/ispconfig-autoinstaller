#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-static-method --class=os-setup/debian/debian13 --method=update-repository
