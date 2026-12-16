//
//  HomeScreen.swift
//  Demo
//
//  Created by Daniel Saidi on 2026-12-14.
//  Copyright © 2026 Kankoda Sweden AB. All rights reserved.
//

import Langlot
import SwiftUI

/// This screen lets you type text, and shows the Langlot
/// candidates for it above the text editor.
struct HomeScreen: View {

    @State private var context = DemoContext()

    @AppStorage("com.kankoda.langlot.demo.language")
    private var languageId = LanglotLanguage(forLocale: .current)?.rawValue ?? "en_US"

    @FocusState private var isFocused: Bool

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                status
                candidateBar
                Divider()
                editor
            }
            .navigationTitle(selectedLanguage?.displayName ?? "Langlot")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    clearButton
                }
                ToolbarItem(placement: .topBarTrailing) {
                    languagePicker
                }
            }
        }
        .task(id: languageId) {
            await context.setup()
            guard let language = LanglotLanguage(rawValue: languageId) else { return }
            await context.setLanguage(language)
        }
        .onAppear {
            context.refreshDownloads()
            isFocused = true
        }
    }
}

private extension HomeScreen {

    var selectedLanguage: LanglotLanguage? {
        LanglotLanguage(rawValue: languageId)
    }

    var sortedLanguages: [LanglotLanguage] {
        Langlot.supportedLanguages.sorted {
            $0.displayName.localizedStandardCompare($1.displayName) == .orderedAscending
        }
    }

    // MARK: - Toolbar

    var clearButton: some View {
        Button("Clear", systemImage: "trash") {
            context.text = ""
        }
        .disabled(context.text.isEmpty)
    }

    var languagePicker: some View {
        Menu {
            Picker("Language", selection: $languageId) {
                ForEach(sortedLanguages, id: \.self) { language in
                    Label(
                        language.displayName,
                        systemImage: context.downloadedLanguages.contains(language)
                            ? "arrow.down.circle.fill" : "arrow.down.circle"
                    )
                    .tag(language.rawValue)
                }
            }
            if let language = selectedLanguage, context.downloadedLanguages.contains(language) {
                Divider()
                Button("Remove Download", systemImage: "trash", role: .destructive) {
                    context.removeDownload(for: language)
                }
            }
        } label: {
            Label(selectedLanguage?.displayName ?? "Language", systemImage: "globe")
                .labelStyle(.titleAndIcon)
        }
    }

    // MARK: - Status

    @ViewBuilder
    var status: some View {
        if let error = context.error {
            statusRow {
                Label(String(describing: error), systemImage: "exclamationmark.triangle")
                    .foregroundStyle(.red)
            }
        } else if let progress = context.downloadProgress {
            statusRow {
                ProgressView(value: progress) {
                    Text("Downloading \(selectedLanguage?.displayName ?? "")…")
                }
            }
        } else if context.isLoading {
            statusRow {
                ProgressView {
                    Text("Loading \(selectedLanguage?.displayName ?? "")…")
                }
            }
        }
    }

    func statusRow<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        content()
            .font(.footnote)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.bar)
    }

    // MARK: - Candidates

    var candidateBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Array(context.candidates.enumerated()), id: \.offset) { _, candidate in
                    candidateButton(for: candidate)
                }
            }
            .padding(.horizontal)
        }
        .frame(height: 56)
        .background(.bar)
        .overlay {
            if context.candidates.isEmpty {
                Text(context.loadedLanguage == nil ? "No language loaded" : "No suggestions")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    func candidateButton(for candidate: LanglotCandidate) -> some View {
        Button {
            context.apply(candidate)
        } label: {
            VStack(spacing: 2) {
                Text(candidate.isNonWord ? "“\(candidate.text)”" : candidate.text)
                    .fontWeight(candidate.isAutocorrect ? .bold : .regular)
                if let badge = candidate.badge {
                    Text(badge)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                candidate.isAutocorrect ? Color.accentColor.opacity(0.2) : Color.secondary.opacity(0.12),
                in: .rect(cornerRadius: 8)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Editor

    var editor: some View {
        TextEditor(text: $context.text)
            .focused($isFocused)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(.horizontal, 12)
    }
}

private extension LanglotLanguage {

    var displayName: String {
        Locale.current.localizedString(forIdentifier: rawValue) ?? rawValue
    }
}

private extension LanglotCandidate {

    /// A short label that describes special candidates.
    var badge: String? {
        if isAutocorrect { return "autocorrect" }
        if isNewCompound { return "compound" }
        return nil
    }
}

#Preview {
    HomeScreen()
}
