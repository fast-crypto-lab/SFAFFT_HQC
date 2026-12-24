#!/usr/bin/env python3
"""Recover and verify the degree-16 minimal polynomial used by q_16,7,k."""

Q_EXPONENTS = (2048, 1792, 1537, 1282, 1027, 772, 517, 512,
               262, 256, 8, 7, 2, 1, 0)


def square(poly):
    return sum(1 << (2 * i) for i in range(poly.bit_length()) if poly >> i & 1)


def multiply(left, right):
    product = 0
    while right:
        if right & 1:
            product ^= left
        left <<= 1
        right >>= 1
    return product


def remainder(poly, modulus):
    degree = modulus.bit_length() - 1
    while poly.bit_length() - 1 >= degree:
        poly ^= modulus << (poly.bit_length() - 1 - degree)
    return poly


def gcd(left, right):
    while right:
        left, right = right, remainder(left, right)
    return left


def solve(columns, target):
    basis = {}
    for index, column in enumerate(columns):
        combination = 1 << index
        while column:
            pivot = column.bit_length() - 1
            if pivot not in basis:
                basis[pivot] = column, combination
                break
            column ^= basis[pivot][0]
            combination ^= basis[pivot][1]

    combination = 0
    while target:
        pivot = target.bit_length() - 1
        if pivot not in basis:
            raise ValueError("q is not a polynomial in s_7")
        target ^= basis[pivot][0]
        combination ^= basis[pivot][1]
    return combination


def exponents(poly):
    return [i for i in range(poly.bit_length()) if poly >> i & 1]


def is_irreducible_degree_16(poly):
    x = 1 << 1
    power = x
    for _ in range(8):
        power = remainder(square(power), poly)
    if gcd(power ^ x, poly) != 1:
        return False
    for _ in range(8):
        power = remainder(square(power), poly)
    return power == x


def main():
    subspace = 1 << 1
    for _ in range(7):
        subspace = square(subspace) ^ subspace

    powers = [1]
    for _ in range(16):
        powers.append(multiply(powers[-1], subspace))

    q = sum(1 << exponent for exponent in Q_EXPONENTS)
    coefficients = solve(powers[:16], q ^ powers[16])
    minimal = (1 << 16) | coefficients
    composed = powers[16]
    for i in range(16):
        if coefficients >> i & 1:
            composed ^= powers[i]

    assert composed == q
    assert is_irreducible_degree_16(minimal)
    print("s_7 exponents:", exponents(subspace))
    print("mu_beta exponents:", list(reversed(exponents(minimal))))
    print(f"mu_beta bit encoding: {minimal:#x}")
    print("composition and irreducibility checks: PASS")


if __name__ == "__main__":
    main()
