import SwiftUI

struct ContentView: View {
    let sampleNotes: [MusicNote] = [
        MusicNote(pitch: "C4", duration: .quarter, measure: 0, beat: 0),
        MusicNote(pitch: "D4", duration: .quarter, measure: 0, beat: 1),
        MusicNote(pitch: "E4", duration: .quarter, measure: 0, beat: 2),
        MusicNote(pitch: "F4", duration: .quarter, measure: 0, beat: 3),
        MusicNote(pitch: "G4", duration: .quarter, measure: 0, beat: 4),
        MusicNote(pitch: "A4", duration: .quarter, measure: 0, beat: 5),
        MusicNote(pitch: "B4", duration: .quarter, measure: 0, beat: 6),
        MusicNote(pitch: "C5", duration: .quarter, measure: 0, beat: 7),
        MusicNote(pitch: "D5", duration: .quarter, measure: 0, beat: 8),
        MusicNote(pitch: "E5", duration: .quarter, measure: 0, beat: 9),
        MusicNote(pitch: "F5", duration: .quarter, measure: 0, beat: 10),
        MusicNote(pitch: "G5", duration: .quarter, measure: 0, beat: 11)]
    
    @State private var highlightedNoteIndex = 0

    var body: some View {
        VStack
        {
            
//            ScrollView(.vertical) {
                MusicSheetView(notes: sampleNotes, highlightedIndex: $highlightedNoteIndex)
                    .frame(width: 1150, height: 100)
//            }
            HStack {
                Button("Prev Note") {
                    if highlightedNoteIndex > 0{
                        highlightedNoteIndex -= 1
                    } else {
                        highlightedNoteIndex = 0
                    }
                    print("Pressed \(highlightedNoteIndex)")
                }
                Button("Next Note") {
                    if highlightedNoteIndex < sampleNotes.count - 1 {
                        highlightedNoteIndex += 1
                    } else {
                        highlightedNoteIndex = 0
                    }
                    print("Pressed \(highlightedNoteIndex)")
                }
            }
            
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
}
