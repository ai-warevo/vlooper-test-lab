#!/bin/bash
# Проверяем, что add() действительно складывает числа
check() {
  local a="$1"
  local b="$2"
  local expected="$3"
  local result
  result=$(python3 -c "from math_logic import add; print(add($a, $b))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! add($a, $b): expected $expected, got $result"
    exit 1
  fi
}

# Положительные числа
check 2 2 4
check 10 5 15

# Отрицательные числа
check -3 -4 -7
check -5 2 -3

# Ноль
check 0 0 0
check 0 7 7
check 7 0 7

# Проверяем, что subtract() действительно вычитает числа
check_sub() {
  local a="$1"
  local b="$2"
  local expected="$3"
  local result
  result=$(python3 -c "from math_logic import subtract; print(subtract($a, $b))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! subtract($a, $b): expected $expected, got $result"
    exit 1
  fi
}

# Положительные числа
check_sub 5 2 3
check_sub 10 5 5

# Отрицательные числа
check_sub 2 5 -3
check_sub -3 -4 1

# Ноль и отрицательный результат (решение владельца в #56: без clamping)
check_sub 0 0 0
check_sub 0 5 -5
check_sub 7 0 7

# Проверяем, что multiply() действительно умножает числа
check_mul() {
  local a="$1"
  local b="$2"
  local expected="$3"
  local result
  result=$(python3 -c "from math_logic import multiply; print(multiply($a, $b))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! multiply($a, $b): expected $expected, got $result"
    exit 1
  fi
}

# Положительные числа
check_mul 2 3 6
check_mul 10 5 50

# Отрицательные числа
check_mul -3 4 -12
check_mul -3 -4 12

# Ноль
check_mul 0 5 0
check_mul 7 0 0
check_mul 0 0 0

# Проверяем, что power() действительно возводит число в степень
check_pow() {
  local a="$1"
  local b="$2"
  local expected="$3"
  local result
  result=$(python3 -c "from math_logic import power; print(power($a, $b))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! power($a, $b): expected $expected, got $result"
    exit 1
  fi
}

check_pow 2 3 8
check_pow 5 0 1

# Проверяем, что cube() действительно возводит число в куб
check_cube() {
  local n="$1"
  local expected="$2"
  local result
  result=$(python3 -c "from math_logic import cube; print(cube($n))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! cube($n): expected $expected, got $result"
# Проверяем, что square() действительно возвращает квадрат числа
check_sq() {
  local n="$1"
  local expected="$2"
  local result
  result=$(python3 -c "from math_logic import square; print(square($n))")

  if [ "$result" -ne "$expected" ]; then
    echo "Test Failed! square($n): expected $expected, got $result"
    exit 1
  fi
}

# Положительные числа
check_cube 2 8
check_cube 3 27

# Отрицательные числа
check_cube -2 -8
check_cube -3 -27

# Ноль
check_cube 0 0
check_sq 3 9
check_sq 10 100

# Отрицательные числа
check_sq -4 16
check_sq -1 1

# Ноль
check_sq 0 0

echo "Test Passed!"
exit 0
