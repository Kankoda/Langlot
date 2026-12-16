//
//  DemoContext.swift
//  Demo
//
//  Created by Daniel Saidi on 2026-12-14.
//  Copyright © 2026 Kankoda Sweden AB. All rights reserved.
//

import Langlot
import SwiftUI

/// This context wraps a Langlot instance, and keeps track of
/// the typed text, the current candidates and loading state.
@MainActor
@Observable
final class DemoContext {

    /// The internal Kankoda license key, which unlocks all
    /// `com.kankoda.*` bundle IDs without network access.
    private let licenseKey = "8AD22D55-827E-47A6-943E-AA7C9D76EBD3"

    /// The Langlot instance, which needs a license for every
    /// language except English.
    private let langlot = Langlot()

    /// Whether the license has been registered.
    private var isLicenseRegistered = false

    /// The text that the user has typed.
    var text = "" {
        didSet { updateCandidates() }
    }

    /// The candidates for the current text.
    private(set) var candidates: [LanglotCandidate] = []

    /// The selected language, which may still be loading.
    private(set) var selectedLanguage: LanglotLanguage?

    /// The currently loaded language.
    private(set) var loadedLanguage: LanglotLanguage?

    /// The download progress of the selected language, if it's downloading.
    private(set) var downloadProgress: Double?

    /// The most recent error, if any.
    private(set) var error: Error?

    /// Languages that are downloaded, which is refreshed after each change.
    private(set) var downloadedLanguages: Set<LanglotLanguage> = []
}

extension DemoContext {

    /// Register the license, if it isn't already registered.
    func setup() async {
        refreshDownloads()
        guard !isLicenseRegistered else { return }
        do {
            try await Langlot.registerLicense(.licenseKey(licenseKey))
            isLicenseRegistered = true
        } catch {
            self.error = error
        }
    }

    /// Whether the selected language is loading.
    var isLoading: Bool {
        selectedLanguage != nil && selectedLanguage != loadedLanguage && error == nil
    }

    /// Set the language, and download it if needed.
    func setLanguage(_ language: LanglotLanguage) async {
        selectedLanguage = language
        error = nil
        downloadProgress = langlot.hasDownloaded(language) ? nil : 0
        do {
            try await langlot.setLanguage(language) { progress in
                Task { @MainActor [weak self] in
                    guard self?.selectedLanguage == language else { return }
                    self?.downloadProgress = progress
                }
            }
            guard selectedLanguage == language else { return }
            loadedLanguage = langlot.language
            downloadProgress = nil
            updateCandidates()
        } catch {
            guard selectedLanguage == language else { return }
            self.error = error
            downloadProgress = nil
        }
        refreshDownloads()
    }

    /// Remove the downloaded file for a language.
    func removeDownload(for language: LanglotLanguage) {
        do {
            try langlot.removeDownload(for: language)
            if loadedLanguage == language {
                loadedLanguage = nil
                updateCandidates()
            }
        } catch {
            self.error = error
        }
        refreshDownloads()
    }

    /// Refresh which languages are downloaded.
    func refreshDownloads() {
        downloadedLanguages = Set(langlot.downloadedLanguages)
    }

    /// Apply a candidate to the text.
    ///
    /// This erases as many glyphs as the candidate says, then
    /// inserts the candidate and a trailing space.
    func apply(_ candidate: LanglotCandidate) {
        var scalars = text.unicodeScalars
        let count = min(candidate.backspaceCount, scalars.count)
        scalars.removeLast(count)
        text = String(scalars) + candidate.text + " "
    }

    /// Whether the next word starts a new sentence.
    var isCapitalizedInput: Bool {
        let trimmed = text.trimmingCharacters(in: .whitespaces)
        guard let last = trimmed.last else { return true }
        let currentWordIsEmpty = text.last?.isWhitespace ?? true
        return currentWordIsEmpty && ".!?".contains(last)
    }
}

private extension DemoContext {

    func updateCandidates() {
        do {
            candidates = try langlot.predict(text, isCapitalizedInput: isCapitalizedInput)
        } catch {
            candidates = []
            self.error = error
        }
    }
}
