#!/usr/bin/env groovy

// Create a sample list
def items = ['apple', 'banana', 'cherry', 'date', 'elderberry']

// Iterate over the list and print each item
for (item in items) {
    println item
}

// Alternative iteration methods:
// items.each { println it }
// items.eachWithIndex { item, index -> println "${index + 1}: ${item}" }