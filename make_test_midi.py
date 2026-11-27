import pretty_midi

midi = pretty_midi.PrettyMIDI(initial_tempo=120)

instrument = pretty_midi.Instrument(program=0)  # Acoustic Grand Piano

# Four notes, each lasting half a second
notes = [
    (60, 0.0, 0.5),
    (64, 0.5, 1.0),
    (67, 1.0, 1.5),
    (72, 1.5, 2.0),
]

for pitch, start, end in notes:
    instrument.notes.append(
        pretty_midi.Note(
            velocity=100,
            pitch=pitch,
            start=start,
            end=end
        )
    )

midi.instruments.append(instrument)
midi.write("sound/songs/midi/test_one_track.mid")
