#!/bin/bash

#df -h | awk {'print $1,$2'}

df -h | awk 'NR==2 {print $4}'
