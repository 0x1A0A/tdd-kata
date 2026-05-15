package codewars

import "fmt"

func SeriesSum(n int) string {

	val := 0.0
	start := 1.0

	for range n {
		val += 1.0 / start
		start += 3.0
	}

	res := fmt.Sprintf("%.2f", val)

	return res
}
