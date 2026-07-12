//
//  ContentView.swift
//  second
//
//  Created by Shubhangi on 10/07/26.
//

import SwiftUI


struct ContentView: View {
    @StateObject private var store = NoteStore()
    @State private var isShowingAddNote = false
    
    var body: some View {
        NavigationStack {
            List{
                ForEach(store.notes){ note in
                    NavigationLink(value: note){
                        VStack(alignment: .leading){
                            Text(note.title).font(.headline)
                            Text(note.content).font(.subheadline).foregroundColor(.gray).lineLimit(1)
                        }
                    }
                        
                }
                .onDelete(perform: store.deleteNote)
            }
            .navigationTitle(Text("Notes"))
            .navigationDestination(for: Note.self) { note in
                NoteDetailScreen(store: store, note: note)
            }
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing){
                    Button(action: {
                        self.isShowingAddNote.toggle()
                    }) {
                        Image(systemName: "plus")
                    }
                
                }
            }
            .sheet(isPresented: $isShowingAddNote) {
                AddNoteView(store: store)
            }
        }
    }
}

#Preview {
    ContentView()
}
