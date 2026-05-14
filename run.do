# ========================================================================
# Processor Verification - Automated Run Script
# ========================================================================

# 1. Purani Compiled Library aur Optimization Cache ko delete karein
# Taki "Virtual interface element not found" jaisa cache error na aaye
if [file exists work] {
    vdel -all
}

# 2. Nayi Work Library banayein
vlib work
vmap work work

# 3. DUT (Design Under Test) Compile karein
# Aapke design.sv mein processor ke saare sub-modules hain
echo "--- Compiling DUT ---"
vlog ./DUT/design.sv

# 4. Testbench aur UVM Environment Compile karein
# top.sv mein baki saari files (agent, env, monitor) `include ho rahi hain
echo "--- Compiling TB ---"
vlog -L uvm +incdir+C:/questasim64_10.7c/uvm-1.1d/src ./Tb/top.sv

# 5. Simulation Launch karein
# -sv_lib: Golden.dll ko link karne ke liye
# -voptargs="+acc": Signals ki visibility ke liye (Debugging helpful)
echo "--- Starting Simulation ---"
vsim -c -L uvm -sv_lib ./Tb/Golden top -voptargs="+acc"

# 6. Signals add karein (Agar GUI use kar rahe hain toh kaam aayega)
# add wave -r /*

# 7. Simulation Run karein
run -all

# 8. Finish
# quit -f