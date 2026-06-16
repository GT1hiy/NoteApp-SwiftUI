//
//  ContentView.swift
//  noteApp
//
//  Created by German Tihiy on 27.04.2026.
//

import SwiftUI

struct ContentView: View {
    @State var arrNotes: [NotesModel] = []
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea().opacity(0.9)
     
                VStack {
                    HStack {
                        Text("Заметки")
                            .font(.system(size: 35, weight: .bold))
                            .foregroundStyle(.white)
                        
                        Spacer()
                        
                        NavigationLink(destination: NotePage(notes: $arrNotes, editingNote: nil)) {
                            Text("Создать")
                                .foregroundStyle(.blue)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    
                    if arrNotes.isEmpty {
                        Spacer()
                        Text("Нет заметок")
                            .foregroundColor(.gray)
                        Spacer()
                    } else {
                        List {
                            ForEach($arrNotes) { $note in
                                NavigationLink(destination: NotePage(notes: $arrNotes, editingNote: note)) {
                                    VStack(alignment: .leading, spacing: 8) {
                                        if !note.mainTitle.isEmpty {
                                            Text(note.mainTitle)
                                                .foregroundColor(.white)
                                                .font(.headline)
                                        }
                                        
                                        if !note.subTitle.isEmpty {
                                            Text(note.subTitle)
                                                .foregroundColor(.gray)
                                                .font(.subheadline)
                                        }
                                    }
                                    .padding(.vertical, 8)
                                }
                                .listRowBackground(Color.black.opacity(0.6))
                            }
                            .onDelete { indexSet in
                                arrNotes.remove(atOffsets: indexSet)
                            }
                        }
                        .scrollContentBackground(.hidden)
                        .background(Color.clear)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    ContentView()
}
