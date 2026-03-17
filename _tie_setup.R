# TIE Present — R Setup Helper
# Sources the ggplot2 theme and registers TIE fonts.
# Usage: source("_tie_setup.R") in your presentation's R setup chunk.

# Auto-discover extension path
tie_path <- list.files("_extensions", pattern = "tie_present$",
                       recursive = TRUE, full.names = TRUE, include.dirs = TRUE)[1]

if (is.na(tie_path)) {
  stop("Could not find the tie_present extension. Make sure it is installed in _extensions/.")
}

# Register Poppins font for ggplot2
sysfonts::font_add_google("Poppins", "Poppins", regular.wt = 300)
showtext::showtext_auto()

# Source the TIE ggplot2 theme and color scales
source(file.path(tie_path, "setup-ggplot2-tie.R"))
