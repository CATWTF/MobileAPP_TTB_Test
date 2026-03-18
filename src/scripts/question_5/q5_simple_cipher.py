def simple_cipher(encrypted: str, k: int) -> str:
    result = []
    for char in encrypted:
        pos = ord(char) - ord('A')
        new_pos = (pos - k) % 26
        result.append(chr(new_pos + ord('A')))
    return ''.join(result)


if __name__ == '__main__':
    encrypted = 'VTAOG'
    k = 2
    print(simple_cipher(encrypted, k))
