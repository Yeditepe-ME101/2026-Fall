
# Tensile test: Load-displacement curve

# Data file
datafile = "Specimen_HamVeri_1.csv"
set datafile separator comma

# Output settings
set terminal qt size 1000,700 font "Arial,12"

# Plot appearance
# set title "Tensile Test: Load-Displacement Curve"
# set xlabel "Displacement (mm)"
# set ylabel "Load (N)"
set title "Tensile Test: Engineering Stress-Strain Curve"
set xlabel "Engineering strain [-]"
set ylabel "Engineering stress [MPa]"

set grid xtics ytics
set border linewidth 1.2
set tics scale 0.8

# Line and point appearance
set style line 1 lc rgb "#0072B2" lw 1.5
set style line 2 lc rgb "#0072B2" pt 7 ps 0.5

# Plot:
# Column 2 = displacement
# Column 4 = load
plot datafile using ($2/88.0):($4/63.1) \
     with lines ls 1 \
     title "Experimental data"
