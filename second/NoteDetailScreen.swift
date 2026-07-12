//
//  NoteDetailScreen.swift
//  second
//
//  Created by Shubhangi on 12/07/26.
//


import SwiftUI

struct NoteDetailScreen: View {
    @ObservedObject var store: NoteStore
    @State var note : Note
    
    var body: some View{
        Form{
            TextField("Title", text: $note.title)
            TextField("Content", text: $note.content, axis: .vertical).lineLimit(1...10)
        }
        .navigationTitle("Edit Note")
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear(){
            store.updateNote(note)
        }
    }
}
