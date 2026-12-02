function positiveSum(arr) {
    return arr.reduce((total, angka) => total + (angka > 0 ? angka : 0), 0)
}
console.log(positiveSum([1, -12, 23, -34, 45, -56, 67, -78, 89]));