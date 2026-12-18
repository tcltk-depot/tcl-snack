namespace eval snackTest {

    namespace export floatListsIdent
    namespace export floatMatricesIdent

    proc _abs { a } {
        if { $a >= 0.0 } {
            return $a
        } else {
            return [expr {-1.0 * $a}]
        }
    }

    proc floatListsIdent { value expected { msg "floatListsIdent" } { delta 1.0E-1 } } {
        # Check, if two lists with floating point values are identical.
        #
        # value      - Test list.
        # expected   - Expected list.
        # msg        - Message for test case.
        # delta      - Precision for floating point comparison.
        #
        # Returns true, if both lists are identical.
        # If the check fails, return false and print message prepended with `"Error:"`.

        if { [llength $expected] != [llength $value] } {
            puts "Error: $msg (List length differ. Expected: [llength $expected] Have: [llength $value])"
            return false
        }
        set index 0
        foreach exp $expected val $value {
            if { [_abs [expr {$exp - $val}]] > $delta } {
                puts "Error: $msg (Values differ at index $index. Expected: $exp Have: $val)"
                return false
            }
            incr index
        }
        return true
    }

    proc floatMatricesIdent { value expected { msg "floatMatricesIdent" } { delta 1.0E-1 } } {
        # Check, if two matrices with floating point values are identical.
        #
        # value      - Test matrix.
        # expected   - Expected matrix.
        # msg        - Message for test case.
        # delta      - Precision for floating point comparison.
        #
        # Returns true, if both matrices are identical.
        # If the check fails, return false and print message prepended with `"Error:"`.

        if { [llength $expected] != [llength $value] } {
            puts "Error: $msg (Matrix rows differ. Expected: [llength $expected] Have: [llength $value])"
            return false
        }
        set row 0
        foreach expRow $expected valRow $value {
            set col 0
            foreach exp $expRow val $valRow {
                if { [_abs [expr {$exp - $val}]] > $delta } {
                    puts "Error: $msg (Values differ at row/col $row/$col. Expected: $exp Have: $val)"
                    return false
                }
                incr col
            }
            incr row
        }
        return true
    }
}

namespace import -force snackTest::*
