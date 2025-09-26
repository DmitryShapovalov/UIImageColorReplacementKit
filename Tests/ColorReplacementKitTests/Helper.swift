//
//  Helper.swift
//  ColorReplacementKit
//
//  Created by Dmytro Shapovalov
//  Copyright © 2025 ColorReplacementKit. All rights reserved.
//

import Testing

infix operator ===: ComparisonPrecedence

func === (lhs: Double, rhs: (value: Double, accuracy: Double)) -> Bool {
  abs(lhs - rhs.value) <= rhs.accuracy
}
