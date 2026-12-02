// STRING & NUMBER

// Soal 1: Balik Kata
const reverseWords = (sentence) => {
    let arr = sentence.trim().split(/\s+/)
    let tampung = []

    for (let i = 0; i < arr.length; i++) {
        tampung.unshift(arr[i])
    }
    return tampung.join(" ")
}
console.log(reverseWords("     halo    pak cik      gimana  kabarnya "));

// Soal 2: Cek Palindrome
const isPalindrome = (str) => {
    const teks = str.replace(/[^a-z0-9]/gi, "").toLowerCase()
    let kiri = 0
    let kanan = teks.length - 1

    while (kiri < kanan) {
        if (teks[kiri] !== teks[kanan]) {
            return false
        }
        kiri++
        kanan--
    }
    return true
}
console.log(isPalindrome("hello world"));
console.log(isPalindrome("A man, a plan, a canal: Panama"));

// Soal 3: Format Angka ke Rupiah
const toRupiah = (amount) => {
    const arr = String(Math.round(Math.abs(amount))).split("")
    let tampung = []

    for (let i = 0; i < arr.length; i++) {
        tampung += arr[i]
        if ((arr.length - i - 1) % 3 === 0 && i !== arr.length - 1) {
            tampung += "."
        }
    }
    return `Rp${tampung}`
}
console.log(toRupiah(150000.56));

// Soal 4: Hitung Frekuensi Kata
const wordCount = (text) => {
    let hasil = {}
    let kata = ""

    for (let i = 0; i < text.length; i++) {
        let kode = text.charCodeAt(i)
        
        if ((kode >= 65 && kode <= 90) || (kode >= 97 && kode <= 122) || (kode >= 48 && kode <= 57)) {
            kata += text[i].toLowerCase()
        } else {
            if (kata !== "") {
                if (hasil[kata]) {
                    hasil[kata]++
                } else {
                    hasil[kata] = 1
                }
                kata = ""
            }
        }
    }
    if (kata !== "") {
        if (hasil[kata]) {
            hasil[kata]++
        } else {
            hasil[kata] = 1
        }
    }
    return hasil
}
console.log(wordCount("Hello hello world!"));

// Soal 5: FizzBuzzPlus
const fizzBuzzPlus = (n) => {
    let arr = []

    for (let i = 1; i <= n; i++) {
        arr.push(i)
    }

    for (let j = 0; j < arr.length; j++) {
        if (arr[j] % 15 === 0) {
            arr[j] = "FizzBuzz"
        } else if (arr[j] % 3 === 0) {
            arr[j] = "Fizz"
        } else if (arr[j] % 5 === 0) {
            arr[j] = "Buzz"
        } else if (arr[j] % 7 === 0) {
            arr[j] = "Plus"
        }
    }
    return arr
}
console.log(fizzBuzzPlus(50));

// ARRAY & OBJECT

// Soal 6: Flatten Array
const flattenArray = (arr) => {
    let hasil = []

    for (let i = 0; i < arr.length; i++) {
        if (Array.isArray(arr[i])) {
            let cekArray = flattenArray(arr[i])

            for (let j = 0; j < cekArray.length; j++) {
                hasil.push(cekArray[j])
            }
        } else {
            hasil.push(arr[i])
        }
    }
    return hasil
};
console.log(flattenArray([1, [2, [3, 4], 5], [6]]))

// Soal 7: Group By
const users = [
    { name: "Budi", role: "admin" },
    { name: "Ari", role: "user" },
    { name: "Siti", role: "user" }
]

const groupBy = (arr, key) => {
    const hasil = Object.create(null)

    for (const item of arr) {
        if (item === null || typeof item !== "object" ||
            !Object.prototype.hasOwnProperty.call(item, key)) {
            continue
        }

        const nilaiKey = item[key]
        if (!hasil[nilaiKey]) hasil[nilaiKey] = []
        hasil[nilaiKey].push(item)
    }

    return hasil
}
console.log(JSON.stringify(groupBy(users, "role"), null, 2))

// CLASS & OOP

// Soal 8: Calculator dengan Method Chaining
class Calculator {
    #value = 0
    #history = []

    get result() {
        return this.#value
    }

    get history() {
        return [...this.#history]
    }

    setValue(value) {
        this.#value = value
        this.#history.push(`setValue(${value})`)
        return this
    }

    add(value) {
        this.#value += value
        this.#history.push(`add(${value})`)
        return this
    }

    subtract(value) {
        this.#value -= value
        this.#history.push(`subtract(${value})`)
        return this
    }

    multiply(value) {
        this.#value *= value
        this.#history.push(`multiply(${value})`)
        return this
    }

    divide(value) {
        if (value !== 0) {
            this.#value /= value
        }
        this.#history.push(`divide(${value})`)
        return this
    }
}
const calc = new Calculator()
calc.setValue(10).add(5).multiply(2)
console.log(calc.result)