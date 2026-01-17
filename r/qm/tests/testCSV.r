#!/usr/bin/env Rscript

# set working directory to R code directory so GDXRRW can be found
setwd("/r/qm")

# install packages if they aren't already on the machine
list.of.packages <- c("gdxrrw_1.0.2.zip", "dplyr", "reshape", "reshape2")
new.packages <- list.of.packages[!(list.of.packages %in% installed.packages()[,"Package"])]
if(length(new.packages)) install.packages(new.packages)


# load required libraries
library(gdxrrw, quietly = TRUE, warn.conflicts = FALSE)
library(plyr, quietly = TRUE, warn.conflicts = FALSE) 
library(dplyr, quietly = TRUE, warn.conflicts = FALSE)
library(reshape, quietly = TRUE, warn.conflicts = FALSE)
library(reshape2, quietly = TRUE, warn.conflicts = FALSE)

# gdxrrw (GAMS GDX) package requires to define path to gams
suppressMessages(igdx("//agpserv7/soft/gams25.0/"))


# load required libraries
library(gdxrrw, quietly = TRUE, warn.conflicts = FALSE)
library(dplyr, quietly = TRUE, warn.conflicts = FALSE)
library(reshape, quietly = TRUE, warn.conflicts = FALSE)
library(reshape2, quietly = TRUE, warn.conflicts = FALSE)

source("src/utils/csvCreation.r", chdir = TRUE)

csvCreation("1278", "batch_test_execution")
