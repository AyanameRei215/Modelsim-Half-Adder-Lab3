restart -force

echo "--- Start of automated half-adder testing ---"

for {set i 0} {$i < 4} {incr i} {
    set val_A [expr {$i / 2}]
    set val_B [expr {$i % 2}]

    force A $val_A
    force B $val_B

    echo "Testing combination: A = $val_A, B = $val_B"
    run 20ns
}

echo "--- Testing successfully completed ---"