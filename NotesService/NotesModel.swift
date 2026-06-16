//
//  NotesModel.swift
//  noteApp
//
//  Created by German Tihiy on 27.04.2026.
//
import Foundation

struct NotesModel: Identifiable {
    var id: UUID
    var mainTitle: String = ""
    var subTitle: String = ""
}
