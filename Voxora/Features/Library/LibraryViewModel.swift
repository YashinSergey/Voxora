//
//  LibraryViewModel.swift
//  Voxora
//
//  Created by mr.Blue on 26.03.2026.
//

import Foundation

@Observable
@MainActor
final class LibraryViewModel {
    
    var isLoading: Bool = false
    var errorMessage: String?
    
    private let bookStorageService: BookStorageServiceProtocol
    
    init(bookStorageService: BookStorageServiceProtocol) {
        self.bookStorageService = bookStorageService
    }
    
    func importBook(from sourceURL: URL) {
        guard !isLoading else { return }
        isLoading = true
        errorMessage = nil
        Task {
            defer { isLoading = false }
            do {
                let url = try await bookStorageService.saveBook(from: sourceURL)
                debugPrint("Book imported successfully: \(url)")
            } catch {
                errorMessage = error.localizedDescription
                debugPrint("Failed to import book: \(error)")
            }
        }
    }
}
