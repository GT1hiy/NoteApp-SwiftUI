//
//  NotePage.swift
//  noteApp
//
//  Created by German Tihiy on 27.04.2026.
//
import SwiftUI

struct NotePage: View {
    @Binding var notes: [NotesModel]
    @Environment(\.dismiss) var dismiss
    @State var mainText: String = ""
    @State var subText: String = ""
    
    var editingNote: NotesModel?  // nil - новая заметка, иначе редактирование
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea().opacity(0.9)
            
            VStack(alignment: .leading) {
                // Кастомная кнопка назад
                Button {
                    saveNote()  // Сохраняем перед уходом
                    dismiss()
                } label: {
                    Text("Назад")
                        .foregroundColor(.blue)
                }
                .padding(.top, 20)
                .padding(.leading, 20)
                
                // Текстовые поля без рамок (как в реальном приложении)
                TextField("Заголовок", text: $mainText)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.top, 40)
                    .submitLabel(.next)
                
                TextField("Описание", text: $subText, axis: .vertical)
                    .font(.body)
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    .lineLimit(5...10)
                
                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)  // Скрываем стандартную кнопку
        .onAppear {
            // Загружаем данные если редактируем существующую заметку
            if let note = editingNote {
                mainText = note.mainTitle
                subText = note.subTitle
            }
        }
    }
    
    // Функция автосохранения
    func saveNote() {
        // Проверяем, есть ли изменения
        let hasChanges = !mainText.isEmpty || !subText.isEmpty
        
        if hasChanges {
            if let existingNote = editingNote,
               let index = notes.firstIndex(where: { $0.id == existingNote.id }) {
                // Обновляем существующую заметку
                notes[index].mainTitle = mainText
                notes[index].subTitle = subText
            } else if editingNote == nil && hasChanges {
                // Создаём новую заметку
                let newNote = NotesModel(id: UUID(), mainTitle: mainText, subTitle: subText)
                notes.append(newNote)
            }
        }
    }
}

#Preview {
    @State var previewNotes = [NotesModel]()
    let sampleNote = NotesModel(id: UUID(), mainTitle: "Пример", subTitle: "Описание")
    return NotePage(notes: $previewNotes, editingNote: sampleNote)
}
