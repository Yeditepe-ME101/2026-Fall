
# Tensile test: Load-displacement curve

# Data file
datafile = "Specimen_HamVeri_1.csv"
set datafile separator comma

# Initial specimen dimensions
A0 = 63.1
L0 = 88.0

# Inset limits
strain_max = 0.008

# Linear regression limits
fit_min = 0.002
fit_max = 0.003

# Linear model
f(x) = E*x + b

# Initial guesses
E = 2e5
b = -0.002*E

# Perform linear regression
fit [fit_min:fit_max] f(x) \
    datafile using ($2/L0):($4/A0) via E,b

# Display modulus in MPa and GPa
print "Young's modulus = ", E, " MPa"
print "Intercept = ", b, " MPa"

# Terminal
set terminal qt size 1100,750 font "Arial,12"

set title "Tensile Test: Engineering Stress-Strain Curve"
set xlabel "Engineering strain [-]"
set ylabel "Engineering stress [MPa]"

set grid xtics ytics
set border linewidth 1.2
set tics scale 0.8

set style line 1 lc rgb "#0072B2" lw 1.5
set style line 2 lc rgb "red" lw 2.0
set style line 3 lc rgb "red" lw 2.0

set multiplot

# ------------------------------------------------
# Main plot
# ------------------------------------------------

set xrange [*:*]
set yrange [0:*]

plot datafile using ($2/L0):($4/A0) \
     with lines ls 1 \
     title "Experimental data", \
     [fit_min-0.002:fit_max+0.002] f(x) \
     with lines ls 2 title "Linear fit"

# ------------------------------------------------
# Inset: Elastic region
# ------------------------------------------------

set origin 0.33, 0.28
set size 0.42, 0.42

set title "Elastic region" font "Arial,10"
set xlabel "Strain [-]" font "Arial,9"
set ylabel "Stress [MPa]" font "Arial,9"

set xrange [0:strain_max]
set yrange [0:*]

set xtics font "Arial,8"
set ytics font "Arial,8"
set border linewidth 1.0
set grid

# Fitted equation annotation
set label 1 sprintf("E = %.2f GPa", E/1000.0) \
    at graph 0.05, 0.90 \
    font "Arial,9" textcolor rgb "red"

set label 2 sprintf("sigma = %.2f eps %+.2f", E, b) \
    at graph 0.05, 0.82 \
    font "Arial,8" textcolor rgb "red"

# Experimental curve and regression line
plot datafile using ($2/L0):($4/A0) \
     with lines ls 1 notitle, \
     [fit_min-0.002:fit_max+0.004] f(x) \
     with lines ls 2 notitle, \
     [fit_min-0.002:fit_max+0.005] f(x-0.002) \
     with lines ls 2 notitle

unset multiplot
