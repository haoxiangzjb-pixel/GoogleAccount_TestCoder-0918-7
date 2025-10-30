#!/usr/bin/env groovy

// Define some variables for interpolation
def name = "Groovy"
def version = "3.0.13"
def today = new Date()
def randomNum = Math.abs(new Random().nextInt(10000))

// Using string interpolation with GString
def interpolatedString = """
Welcome to ${name}!
Version: ${version}
Today's date: ${today}
Random number: ${randomNum}
This is an example of string interpolation in Groovy.
"""

// Generate a random filename
def randomFileName = "output_${randomNum}.txt"

// Save the interpolated string to the randomly named file
File file = new File(randomFileName)
file.write(interpolatedString)

println "String interpolation result saved to: ${randomFileName}"
println "Content:"
println interpolatedString