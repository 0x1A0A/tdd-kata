package codewars

import "math"

func FindNextSquare(sq int64) int64 {

	s := math.Sqrt(float64(sq))

	if math.Floor(s) != s {
		return -1
	}

	return int64(math.Pow(s+1, 2))
}
