//
//  PillView.swift
//  POIKUS-Training
//
//  Created by Dilda Ezgi Metincan Demir on 5.08.2025.
//

import SwiftUI

public struct PillView<LeftContent: View, RightContent: View, BadgeContent: View>: View {
    // MARK: - Configuration
    private let title: String
    private let isSelected: Bool
    private let isDisabled: Bool
    private let isLoading: Bool
    private let onTap: (() -> Void)?

    // Style customizations
    private let backgroundColor: Color
    private let selectedColor: Color
    private let disabledColor: Color
    private let textColor: Color
    private let selectedTextColor: Color
    private let font: Font
    private let horizontalPadding: CGFloat
    private let verticalPadding: CGFloat
    private let cornerRadius: CGFloat
    private let shadowRadius: CGFloat
    private let borderWidth: CGFloat
    private let selectedBorderWidth: CGFloat

    // Content builders
    private let leftContent: () -> LeftContent
    private let rightContent: () -> RightContent
    private let badgeContent: () -> BadgeContent

    /// Creates a configurable PillView.
    public init(
        title: String,
        isSelected: Bool = false,
        isDisabled: Bool = false,
        isLoading: Bool = false,
        backgroundColor: Color = Color.white.opacity(0.2),
        selectedColor: Color = Color.accentColor.opacity(0.2),
        disabledColor: Color = Color.gray.opacity(0.1),
        textColor: Color = Color.primary,
        selectedTextColor: Color = Color.accentColor,
        font: Font = .system(size: 14, weight: .medium),
        horizontalPadding: CGFloat = 12,
        verticalPadding: CGFloat = 8,
        cornerRadius: CGFloat = 20,
        shadowRadius: CGFloat = 0,
        borderWidth: CGFloat = 0,
        selectedBorderWidth: CGFloat = 2,
        onTap: (() -> Void)? = nil,
        @ViewBuilder leftContent: @escaping () -> LeftContent = { EmptyView() },
        @ViewBuilder rightContent: @escaping () -> RightContent = { EmptyView() },
        @ViewBuilder badgeContent: @escaping () -> BadgeContent = { EmptyView() }
    ) {
        self.title = title
        self.isSelected = isSelected
        self.isDisabled = isDisabled
        self.isLoading = isLoading
        self.backgroundColor = backgroundColor
        self.selectedColor = selectedColor
        self.disabledColor = disabledColor
        self.textColor = textColor
        self.selectedTextColor = selectedTextColor
        self.font = font
        self.horizontalPadding = horizontalPadding
        self.verticalPadding = verticalPadding
        self.cornerRadius = cornerRadius
        self.shadowRadius = shadowRadius
        self.borderWidth = borderWidth
        self.selectedBorderWidth = selectedBorderWidth
        self.onTap = onTap
        self.leftContent = leftContent
        self.rightContent = rightContent
        self.badgeContent = badgeContent
    }

    public var body: some View {
        let bgColor = isDisabled ? disabledColor : (isSelected ? selectedColor : backgroundColor)
        let fgColor = isSelected ? selectedTextColor : textColor
        let lineWidth = isSelected ? selectedBorderWidth : borderWidth

        HStack(spacing: 8) {
            leftContent()
            if isLoading {
                ProgressView()
            } else {
                Text(title)
                    .font(font)
            }
            rightContent()
        }
        .padding(.vertical, verticalPadding)
        .padding(.horizontal, horizontalPadding)
        .background(
            Capsule()
                .fill(bgColor)
        )
        .overlay(
            Capsule()
                .stroke(fgColor, lineWidth: lineWidth)
        )
        .foregroundColor(fgColor)
        .cornerRadius(cornerRadius)
        .shadow(radius: shadowRadius)
        .overlay(
            badgeContent()
                .offset(x: horizontalPadding, y: -verticalPadding / 0.5),
            alignment: .topTrailing
        )
        .opacity(isDisabled ? 0.6 : 1)
        .contentShape(Capsule())
        .onTapGesture {
            guard !isDisabled else { return }
            onTap?()
            // Optional: add haptic feedback here if desired
        }
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#if DEBUG
struct PillView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 25) {
            PillView(title: "Default")
            
            PillView(
                title: "Pinky",
                isSelected: true,
                selectedColor: .pink,
                selectedTextColor: .white
            )
            
            PillView(
                title: "Selected",
                isSelected: true
            )
            
            PillView(
                title: "Disabled",
                isDisabled: true
            )
            
            PillView(
                title: "Icons & Badge",
                isSelected: true,
                selectedColor: .purple,
                selectedTextColor: .white,
                leftContent: {
                    Image(systemName: "heart.fill")
                },
                rightContent: {
                    Image(systemName: "chevron.right")
                },
            )
            
            PillView(
                title: "Loading",
                isLoading: true,
                onTap: { print("Should not trigger while loading") }
            )
            
            PillView(
                title: "Badge",
                badgeContent: {
                    Text("NEW")
                        .font(.caption2)
                        .padding(6)
                        .background(Capsule().fill(Color.red))
                        .foregroundColor(.white)
                }
            )
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
#endif
