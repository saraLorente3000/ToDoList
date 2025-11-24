import SwiftUI

struct AccessibleFieldModifier: ViewModifier {
    let label: String
    let hint: String?
    let value: String?
    let sortPriority: Double?
    let isButton: Bool

    func body(content: Content) -> some View {
        var modifiedContent = content
            .accessibilityLabel(LocalizedStringKey(label))
            .accessibilityAddTraits(isButton ? .isButton : [])

        if let hint {
            modifiedContent = modifiedContent.accessibilityHint(LocalizedStringKey(hint))
        }

        if let value {
            modifiedContent = modifiedContent.accessibilityValue(value)
        }

        if let sortPriority {
            modifiedContent = modifiedContent.accessibilitySortPriority(sortPriority)
        }

        return modifiedContent
    }
}

extension View {
    func accessibleField(
        label: String,
        hint: String? = nil,
        value: String? = nil,
        sortPriority: Double? = nil,
    ) -> some View {
        modifier(AccessibleFieldModifier(
            label: label,
            hint: hint,
            value: value,
            sortPriority: sortPriority,
            isButton: false
        ))
    }

    func accessibleButton(
        label: String,
        hint: String? = nil,
        value: String? = nil,
        sortPriority: Double? = nil,
    ) -> some View {
        modifier(AccessibleFieldModifier(
            label: label,
            hint: hint,
            value: value,
            sortPriority: sortPriority,
            isButton: true
        ))
    }
}
