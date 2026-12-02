// BASIC FUNCTION
// const penjumlahan = (a, b) => {
//     return a + b
// }
// console.log(`Hasil penjumlahan: ${penjumlahan(3, 4)}`);

// MEMBUAT PAPAN CATUR
// const checkerBoard = (n) => {
//     let store = ""
//     for (let i = 1; i <= n; i++) {
//         if (i % 2 === 0) {
//             for (let j = 1; j <= n; j++) {
//                 if (j % 2 === 0) store += "[#]"
//                 else store += "[ ]"
//             }
//         }
//         else {
//             for (let j = 1; j <= n; j++) {
//                 if (j % 2 === 0) store += "[ ]"
//                 else store += "[#]"
//             }
//         }
//         store += "\n"
//     }
//     return store
// }
// console.log(checkerBoard(8));

// let n = 8
// let result = ""
// for (let i = 0; i < n; i++) {
//     for (let j = 0; j < n; j++) {
//         result += (i + j) % 2 === 0 ? '[#]' : '[ ]'
//     }
//     result += "\n"
// }
// console.log(result);

// PERMUTASI
/*
    A   B   C   D
    -------------
    B   C   D
    C   D
    D
*/

// const arr = ["a", "b", "c", "d"]
// const tes = arr[0] + arr[1]
// let arrTemp = []
// console.log(tes);
// arrTemp.push(tes)
// console.log(arrTemp);

const permutasi = (arr) => {
    let tampung = []
    for (let i = 0; i < arr.length; i++) {
        for (let j = i + 1; j < arr.length; j++) {
            tampung.push([arr[i], arr[j]])
        }
    }
    return tampung
}
console.log(permutasi(["a", "b", "c", "d", "e"]));