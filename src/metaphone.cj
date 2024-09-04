package metaphone4cj

import std.collection.*

private var normalized: String = ""
private var index = 0

private const sh = r'X'
private const th = r'0'

public func metaphone(value: String): String {
    if (value.isEmpty()) {
        return value
    }

    normalized = pretreatment(value)

    if (normalized.isEmpty()) {
        return normalized
    }

    index = 0
    let phonized = StringBuilder()
    let next = atFactory(1)
    let current = atFactory(0)
    let previous = atFactory(-1)
    
    match (current()) {
        case 'A' => 
            // 'AE' becomes 'E'
            if (next() == r'E') {
                phonized.append('E')
                index += 2
            } else {
                phonized.append('A')
                index ++
            }
        case 'E' | 'I' | 'O' | 'U' =>
            // Vowels are kept (already did 'A')
            phonized.append(current())
            index ++
        case 'G' | 'K' | 'P' => 
            // '[GKP]N' becomes 'N'
            if (next() == r'N') {
                phonized.append('N')
                index += 2
            }
        case 'W' =>
            let char = next()
            // 'WH' becomes 'W'
            if (char == r'H') {
                phonized.append('W')
                index += 2
            }
            // 'WR' becomes 'R'
            else if (char == r'R') {
                phonized.append(char)
                index += 2
            } 
            // 'W' if followed by a vowel
            else if (vowel(char)) {
                phonized.append('W')
                index += 2
            }
        case 'X' =>
            // 'X' becomes 'S   '
            phonized.append('S')
            index ++
        case _ => 0
    }
    

    while (current() != r' ') {
        var skip = 1

        while (current() == previous() && current() != r'C') {
            index += skip
            continue
        }

        let char = current()

        match (char) {
            case 'B' => 
                // 'B' -> 'B' unless in 'MB'
                if (previous() != r'M') {
                    phonized.append('B')
                }
            case 'C' =>
                if (soft(next())) {
                    if (next() == r'I' && at(2) == r'A') {
                        phonized.append(sh)
                    } else if (previous() != r'S') {
                        phonized.append('S')
                    } 
                } else if (next() == r'H') {
                    phonized.append(sh)
                    skip ++
                } else {
                    phonized.append('K')
                }
                
            case 'D' => 
                if (next() == r'G' && soft(at(2))) {
                    phonized.append('J')
                    skip ++
                } else {
                    phonized.append('T')
                }
            case 'G' =>
                if (next() == r'H') {
                    if ( !(noGhToF(at(-3))) || at(-4) == r'H') {
                        phonized.append('F')
                        skip ++
                    }
                } 
                else if (next() == r'N') {
                    if (!(!at(2).isAsciiLetter() || at(2) == r'E' && at(3) == r'D')) {
                        phonized.append('K')
                    }
                } else if (soft(next()) && previous() != r'G') {
                    phonized.append('J')
                } else {
                    phonized.append('K')
                }
            case 'H' =>
                if (vowel(next()) && !dipthongH(previous())) {
                    phonized.append('H')
                }
            case 'K' =>
                if (previous() != r'C') {
                    phonized.append('K')
                }
            case 'P' =>
                phonized.append(if (next() == r'H') {'F'} else {'P'} )
            case 'Q' =>
                // 'Q' becoms 'K'
                phonized.append('K')
            case 'S' =>
                if (next() == r'I' && (at(2) == r'O' || at(2) == r'A')) {
                    phonized.append(sh)
                } else if (next() == r'H') {
                    phonized.append(sh)
                    skip ++
                } else {
                    phonized.append('S')
                }
            case 'T' =>
                if (next() == r'I' && (at(2) == r'O' || at(2) == r'A')) {
                    phonized.append(sh)
                } else if (next() == r'H') {
                    phonized.append(th)
                    skip ++
                } else if (!(next() == r'C' && at(2) == r'H')) {
                    phonized.append('T')
                }
            case 'V' =>
                // 'V' becoms 'F'
                phonized.append('F')
            case 'W' =>
                // 'W' if followed by a vowel
                if (vowel(next())) {
                    phonized.append('W')
                }
            case 'X' =>
                // 'X' becoms 'KS'
                phonized.append('KS')
            case 'Y' =>
                // 'Y' if followed by a vowel
                if (vowel(next())) {
                    phonized.append('Y')
                }
            case 'Z' =>
                // 'Z' becomes 'S'
                phonized.append('S')
            case 'F' | 'J' | 'L' | 'M' | 'N' | 'R' => 
                // No transformation
                phonized.append(current())
            case _ => 0
        }

        index += skip
    }

    return phonized.toString()
}

private func pretreatment(value: String): String {
    let builder = StringBuilder()
    for (i in value) {
        if (i.isAsciiLetter()) {
            builder.append(Rune(i.toAsciiUpperCase()))
        }
    }
    return builder.toString()
}

private func at(offset: Int64): Rune {
    let t = normalized.tryGet(index + offset)
    if (t.isNone()) {
        return r' '
    }
    return Rune(t.getOrThrow())
}

private func atFactory(offset: Int64) {
    return { => return at(offset)}
}

private func vowel(char: Rune) {
    return (
        char == r'A' ||
        char == r'E' ||
        char == r'I' ||
        char == r'O' ||
        char == r'U'
    )
}

private func soft(char: Rune) {
    return char == r'E' || char == r'I' || char == r'Y'
}

private func noGhToF(char: Rune) {
  return char == r'B' || char == r'D' || char == r'H'
}

private func dipthongH(char: Rune) {
    return (
        char == r'C' ||
        char == r'G' ||
        char == r'P' ||
        char == r'S' ||
        char == r'T'
  )
}