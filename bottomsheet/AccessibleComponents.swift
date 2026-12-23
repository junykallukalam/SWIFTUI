//
//  AccessibleComponents.swift
//  bottomsheet
//

import SwiftUI

struct SectionHeading: View {
    let title: String
    let font: Font

    init(_ title: String, font: Font = .headline) {
        self.title = title
        self.font = font
    }

    var body: some View {
        Text(title)
            .font(font)
            .accessibilityAddTraits(.isHeader)
    }
}

struct DetailRow: View {
    let title: String
    let value: String
    let spacing: CGFloat

    init(title: String, value: String, spacing: CGFloat = 20) {
        self.title = title
        self.value = value
        self.spacing = spacing
    }

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            SectionHeading(title)
            Text(value)
        }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isHeader)
    }
}

struct EditableDetailRow<Content: View>: View {
    let title: String
    let spacing: CGFloat
    let content: Content

    init(
        title: String,
        spacing: CGFloat = 20,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.spacing = spacing
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            SectionHeading(title)
            content
        }
        .accessibilityElement(children: .contain)
    }
}

struct ContactListRow: View {
    let name: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(name)
                    .font(.system(size: 18, weight: .regular))

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color.gray)
                    .accessibilityHidden(true)
            }
            .padding()
        }
    }
}
