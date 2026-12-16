#!/bin/bash

# Simple Interest Calculator
# Formula: SI = (Principal × Rate × Time) / 100

echo "=== Simple Interest Calculator ==="

# Read inputs from the user
read -p "Enter the principal amount: " principal
read -p "Enter the rate of interest (%): " rate
read -p "Enter the time period (years): " time

# Validate that inputs are numbers
if ! [[ "$principal" =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   ! [[ "$rate" =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   ! [[ "$time" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Error: Please enter valid positive numbers."
    exit 1
fi

# Calculate simple interest and total amount
simple_interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

# Display the results
echo ""
echo "--- Result ---"
echo "Principal:       $principal"
echo "Rate of interest: $rate%"
echo "Time period:     $time years"
echo "Simple interest:  $simple_interest"
echo "Total amount:     $total_amount"
