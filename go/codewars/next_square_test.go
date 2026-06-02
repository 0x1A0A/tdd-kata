package codewars

import "testing"

func TestNextSquare(t *testing.T) {
	if FindNextSquare(114) != -1 {
		t.Errorf("114 is not perfect square")
	}

	if FindNextSquare(121) != 144 {
		t.Errorf("next of 121 is 144")
	}

	if FindNextSquare(625) != 676 {
		t.Errorf("next of 625 is 676")
	}
}
