#!/bin/bash

awk '/INFO/ {print $1,$2,$4}' zookeeper.log
