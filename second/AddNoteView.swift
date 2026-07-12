//
//  AddNoteView.swift
//  second
//
//  Created by Shubhangi on 12/07/26.
//

import Foundation
import SwiftUI

struct AddNoteView : View{
    @ObservedObject var store: NoteStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String = ""
    @State private var content: String = ""
    
    var body: some View {
        NavigationStack{
            Form{
                Section(header: Text("Add a note")){
                    TextField("Title", text: $title)
                    TextField("Content", text: $content).lineLimit(1...10)
                }
            }
            .navigationTitle("Add a note")
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancel"){ dismiss()}
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Add"){
                        store.addNote(title: title, content: content)
                        dismiss()
                    }
                    .disabled(title.isEmpty || content.isEmpty)
                }
            }
        }
    }

 
}
