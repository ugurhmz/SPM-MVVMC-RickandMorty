// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public struct RMCharacterResponse: Codable, Sendable {
    public let results: [RMCharacter]
    
    public init(results: [RMCharacter]) {
        self.results = results
    }
}

public struct RMCharacter: Codable, Sendable {
    public let id: Int
    public let name: String
    public let status: String
    public let species: String
    public let image: String
    
    public init(id: Int, name: String, status: String, species: String, image: String) {
        self.id = id
        self.name = name
        self.status = status
        self.species = species
        self.image = image
    }
}
