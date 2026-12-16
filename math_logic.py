"""Simple arithmetic helpers."""


def add(a, b):
    return a + b


def subtract(a, b):
    # Owner decision in #56: plain arithmetic, no clamping,
    # so subtract(0, 5) == -5.
    return a - b


def multiply(a, b):
    return a * b


def power(a, b):
    return a ** b


def cube(n):
    return n * n * n

def square(n):
    return n * n

