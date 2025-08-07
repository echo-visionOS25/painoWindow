//
//  MusicSheetView.swift
//  painoWindow
//
//  Created by AUNG TAYZA OO on 7/8/25.
//

import SwiftUI

struct MusicSheetView: View {
    let notes: [MusicNote]
    @Binding var highlightedIndex: Int
    private let space: CGFloat = 2
    var body: some View {
        ZStack(alignment: .topLeading) {
            StaffView(space: space)
           
                ForEach(Array(notes.enumerated()), id: \.element.id) {
                    index, note in NoteView(note: note, space: space, currentNote: (highlightedIndex == index))
                        .padding(.leading, CGFloat(note.beat) * 20 * space)
                    
                }
                .frame(height: 100)
                
            
            
        }
    }
}

//#Preview(windowStyle: .automatic){
//    let sampleNotes: [MusicNote] = [
////        MusicNote(pitch/*: "C4", duration: .quarter, me*/asure: 0, beat: 0),
//        MusicNote(pitch: "C4", duration: .quarter, measure: 0, beat: 0),
//        MusicNote(pitch: "D4", duration: .quarter, measure: 0, beat: 1),
//        MusicNote(pitch: "E4", duration: .quarter, measure: 0, beat: 2),
//        MusicNote(pitch: "F4", duration: .quarter, measure: 0, beat: 3),
//        MusicNote(pitch: "G4", duration: .quarter, measure: 0, beat: 4),
//        MusicNote(pitch: "A4", duration: .quarter, measure: 0, beat: 5),
//        MusicNote(pitch: "B4", duration: .quarter, measure: 0, beat: 6),
//        MusicNote(pitch: "C5", duration: .quarter, measure: 0, beat: 7),
//        MusicNote(pitch: "D5", duration: .quarter, measure: 0, beat: 8),
//        MusicNote(pitch: "E5", duration: .quarter, measure: 0, beat: 9),
//        MusicNote(pitch: "F5", duration: .quarter, measure: 0, beat: 10),
//        MusicNote(pitch: "G5", duration: .quarter, measure: 0, beat: 11),
//        ]
//    MusicSheetView(notes: sampleNotes,highlightedIndex: 1)
//               .frame(width: 800, height: 400)
//               .padding()
//}
