//
//  NoteStore.swift
//  second
//
//  Created by Shubhangi on 12/07/26.
//

import Foundation
import SwiftUI
import Combine

class NoteStore : ObservableObject{
    @Published var notes: [Note] = []
    
    private let saveKey = "SaveKey"
    
    init() {
        load()
    }
    
    
 
    func addNote(title: String, content: String) {
        let note = Note(title: title, content: content)
        notes.insert(note, at: 0)
        save()
    }

    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = note
        }
        save()
    }
    
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        save()
    }
    
    
    func save() {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
        
    }
    
    func load(){
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Note].self, from: data) {
            notes = decoded
        }
            
           
    }
    
}
