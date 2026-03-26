//
//  ContentView.swift
//  Voxora
//
//  Created by mr.Blue on 26.03.2026.
//

import SwiftUI


struct LibraryView: View {
    
    @State private var viewModel: LibraryViewModel
    @State private var isImporterPresented = false

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.timestamp, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>
    
    init() {
        _viewModel = State(initialValue: LibraryViewModel(bookStorageService: BookStorageService.shared))
    }

    var body: some View {
        NavigationView {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        Text("Item at \(item.timestamp!, formatter: itemFormatter)")
                    } label: {
                        Text(item.timestamp!, formatter: itemFormatter)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button {
                        isImporterPresented = true
                    } label: {
                        Label("Choose PDFs to combine", systemImage: "doc.circle")
                    }
                    .fileImporter(
                        isPresented: $isImporterPresented,
                        allowedContentTypes: [.fb2],
                        allowsMultipleSelection: false
                    ) { result in
                        switch result {
                            case .success(let files):
                                files.forEach { file in
                                    viewModel.importBook(from: file)
                                }
                            case .failure(let error):
                                print(error)
                        }
                    }
                }
            }
            Text("Select an item")
        }
    }

    private func addItem() {
        #warning("To implement")
    }

    private func deleteItems(offsets: IndexSet) {
        #warning("To implement")
    }
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()

#Preview {
    LibraryView()
}
