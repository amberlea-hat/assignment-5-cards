//
//  ListSelection.swift
//  Cards
//
//  Created by Amber Hatfield on 9/14/25.
//

import SwiftUI

enum ListState {
    case list, carousel
}

struct ListSelection: View {
    @Binding var listState: ListState
    var body: some View {
        Picker(selection: $listState, label: Text("")) {
            Image(systemName: "square.grid.2x2.fill")
                .tag(ListState.list)
            Image(systemName: "square.stack.fill")
                .tag(ListState.carousel)
        }
        .pickerStyle(.segmented)
        .frame(width: 200)
    }
}

#Preview {
    ListSelection(listState: .constant(.list))
}
