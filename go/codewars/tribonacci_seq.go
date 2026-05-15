package codewars

func Tribonacci(signature [3]float64, n int) []float64 {
	if n <= 3 {
		return signature[0:n]
	}

	tempSignature := append([]float64{}, signature[0], signature[1], signature[2])

	for i := range n - 3 {
		index := i + 2
		val := tempSignature[index] + tempSignature[index-1] + tempSignature[index-2]

		tempSignature = append(tempSignature, val)
	}

	return tempSignature
}
