//
//  BookStorageService.swift
//  Voxora
//
//  Created by mr.Blue on 26.03.2026.
//

import Foundation

//MARK: - BookStorageServiceProtocol
protocol BookStorageServiceProtocol: AnyObject {
    func saveBook(from sourceURL: URL) async throws -> URL
}

//MARK: - BookStorageService
final class BookStorageService: BookStorageServiceProtocol {
    
    static let shared = BookStorageService()
    
    func saveBook(from sourceURL: URL) async throws -> URL {
        let fileManager = FileManager.default
        
        let didStartAccessing = sourceURL.startAccessingSecurityScopedResource()
        defer {
            if didStartAccessing {
                sourceURL.stopAccessingSecurityScopedResource()
            }
        }
        
        let appSupportURL = try fileManager.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )
          
        let booksDirectoryURL = appSupportURL
            .appendingPathComponent("Voxora", isDirectory: true)
            .appendingPathComponent("Books", isDirectory: true)
        
        if !fileManager.fileExists(atPath: booksDirectoryURL.path) {
            try fileManager.createDirectory(
                at: booksDirectoryURL,
                withIntermediateDirectories: true
            )
        }
        
        let fileExtension = sourceURL.pathExtension
        let fileName = UUID().uuidString + (fileExtension.isEmpty ? "" : ".\(fileExtension)")
        let destinationURL = booksDirectoryURL.appendingPathComponent(fileName)
        
        if fileManager.fileExists(atPath: destinationURL.path) {
            try fileManager.removeItem(at: destinationURL)
        }
        
        try fileManager.copyItem(at: sourceURL, to: destinationURL)
        
        return destinationURL
    }
}

