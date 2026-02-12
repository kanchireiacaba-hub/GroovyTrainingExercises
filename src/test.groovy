print("Enter a word: ")
def word = System.in.newReader().readLine().toUpperCase()

def totalValue = 0

def alphabet = [
        'A':1, 'E':1, 'I':1, 'O':1, 'U':1,
        'L':1, 'N':1, 'R':1, 'S':1, 'T':1,
        'D':2, 'G':2,
        'B':3, 'C':3, 'M':3, 'P':3,
        'F':4, 'H':4, 'V':4, 'W':4, 'Y':4,
        'K':5,
        'J':8, 'X':8,
        'Q':10, 'Z':10
]

// Print alphabet values
alphabet.each { println(it) }

println("\nLetter values:")

word.each { ch ->
    def letter = ch.toString()
    def value = alphabet.get(letter, 0)
    println("$letter = $value")
    totalValue += value
}

println("\nTotal value = $totalValue")



