#!/usr/bin/env Rscript

##############################################################################################
#
#   Quality Management for FarmDyn
#
#   This script can be used to compare your local FarmDyn modifications
#   with any given revision.
#
#   On the server, this script is supposed to automatically run once a commit was done.
#   The resulting .gdx files for each run are stored in the
#   \\agpserv7\agpo\work1\dairydyn\results\qm folder.
#
#   Till Kuhn & Christoph Pahmeyer
##############################################################################################

# set working directory to R code directory so GDXRRW can be found
setwd("r/qm")

# install packages if they aren't already on the machine
list.of.packages <- c("gdxrrw_1.0.2.zip", "dplyr", "reshape", "reshape2")
new.packages <- list.of.packages[!(list.of.packages %in% installed.packages()[,"Package"])]
if(length(new.packages)) install.packages(new.packages, repos="http://cran.rstudio.com/")


# load required libraries
library(gdxrrw, quietly = TRUE, warn.conflicts = FALSE)
library(plyr, quietly = TRUE, warn.conflicts = FALSE) 
library(dplyr, quietly = TRUE, warn.conflicts = FALSE)
library(reshape, quietly = TRUE, warn.conflicts = FALSE)
library(reshape2, quietly = TRUE, warn.conflicts = FALSE)

# gdxrrw (GAMS GDX) package requires to define path to gams
suppressMessages(igdx("N:/soft/gams25.0/"))

# check if no command line argument was requested (then do local check), or if the script is executed from the server
args = commandArgs(trailingOnly=TRUE)

if (length(args) == 0) {
  source("src/localCheck.r")
} else if (args[1] == "server" | args[1] == "Server") {
  source("src/serverCheck.r")
} else if (is.numeric(as.integer(args[1])) & length(args) > 1) {
  source("src/batchRevision.r")
} else {
  message("Unknown command passed to script. Either run the script without any command (local QM checking), or with 'server' argument.")
}
