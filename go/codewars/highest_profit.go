package codewars

func MinMax(arr []int) [2]int {
	mn, mx := arr[0], arr[0]

	for _, val := range arr[1:] {
		if mn > val {
			mn = val
		}

		if mx < val {
			mx = val
		}
	}

	return [2]int{mn, mx}
}
