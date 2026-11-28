
# Tensile test: Load-displacement curve

# Data file
datafile = "Specimen_HamVeri_1.csv"
set datafile separator comma

# Initial specimen dimensions
A0 = 63.1
L0 = 88.0

# Elastic region limits (adjust after inspecting your data)
strain_max = 0.005

set terminal qt size 1100,750 font "Arial,12"

set title "Tensile Test: Engineering Stress-Strain Curve"
set xlabel "Engineering strain [-]"
set ylabel "Engineering stress [MPa]"

set grid xtics ytics
set border linewidth 1.2
set tics scale 0.8

set style line 1 lc rgb "#0072B2" lw 1.5

# Main plot
set xrange [*:*]
set yrange [0:*]

set multiplot

plot datafile using ($2/L0):($4/A0) \
     with lines ls 1 \
     title "Experimental data"

# ------------------------------------------------
# Inset: Elastic region
# ------------------------------------------------

# Position and size in normalized screen coordinates
set origin 0.53, 0.48
set size 0.42, 0.42

# Inset axes
set title "Elastic region" font "Arial,10"
set xlabel "Strain [-]" font "Arial,9"
set ylabel "Stress [MPa]" font "Arial,9"

set xrange [0:strain_max]
set yrange [0:*]

set xtics font "Arial,8"
set ytics font "Arial,8"
set border linewidth 1.0
set grid

plot datafile using ($2/L0):($4/A0) \
     with lines ls 1 notitle

unset multiplot
