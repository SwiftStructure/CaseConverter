# ``CaseConverter``

A case conversion utility that transforms strings between various naming conventions.

## Overview

```swift
import CaseConverter

let input = "hello_world example"
// preferred style
input.convert(to: .upperCamel) // "HelloWorldExample"
// alternative style
ConversionCase.kebab.convert(input) // "hello-world-example"
```
