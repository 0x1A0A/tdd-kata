package codewars

import (
	"testing"
)

func TestSeries1(t *testing.T) {
	result := SeriesSum(1)

	if result != "1.00" {
		t.Errorf("expect 1 found %s", result)
	}
}

func TestSeries2(t *testing.T) {
	result := SeriesSum(2)
	if result != "1.25" {
		t.Errorf("expect 1 found %s", result)
	}
}

func TestSeries10(t *testing.T) {
	result := SeriesSum(10)
	if result != "1.81" {
		t.Errorf("expect 1 found %s", result)
	}
}
