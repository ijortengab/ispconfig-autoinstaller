#!/bin/bash

use ijortengab/rcm rcm-object

rcm-object run-static-method --class=os-setup/debian --method=update-repository
