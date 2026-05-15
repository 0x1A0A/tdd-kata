package codewars

import (
	"testing"
)

func compare(a []float64, b []float64) bool {
	if len(a) != len(b) {
		return false
	}

	for i := range len(a) {
		if a[i] != b[i] {
			return false
		}
	}

	return true
}

func TestTribonacci0_0_1(t *testing.T) {
	res := Tribonacci([3]float64{0, 0, 1}, 0)

	if !compare(res, []float64{}) {
		t.Errorf("1 - expect [] found %v", res)
	}

	res = Tribonacci([3]float64{0, 0, 1}, 1)

	if !compare(res, []float64{0}) {
		t.Errorf("2 - expect [0] found %v", res)
	}

	res = Tribonacci([3]float64{0, 0, 1}, 3)

	if !compare(res, []float64{0, 0, 1}) {
		t.Errorf("2 - expect [0, 0, 1] found %v", res)
	}

	res = Tribonacci([3]float64{0, 0, 1}, 6)

	if !compare(res, []float64{0, 0, 1, 1, 2, 4}) {
		t.Errorf("2 - expect [0, 0, 1, 1, 2, 4] found %v", res)
	}
}
