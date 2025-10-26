//
//  main.swift
//  call_ai
//
//  Created by coyuki on 2025/10/26.
//

import Foundation
import FoundationModels

let args = CommandLine.arguments
let prompt = if args.count > 1 {
    args[1]
} else {
    "I didn't do anything today"
}

let session = LanguageModelSession()
do {
    let resp = try await session.respond(to: prompt)
    print(resp.content)
} catch {
    print("error: \(error)")
}
