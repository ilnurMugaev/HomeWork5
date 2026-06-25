//
//  FormatsView.swift
//  HomeWork5
//
//  Created by Ilnur Mugaev on 25.06.2026.
//

import SwiftUI

struct FormatsView: View {
    private let sampleDate = Date()
    private let sampleAmount = Decimal(1_234_567.89)
    private let sampleDistance = Measurement(value: 42.195, unit: UnitLength.kilometers)
    
    private var locale: Locale { .autoupdatingCurrent }
    
    var body: some View {
        NavigationStack {
            Form {
                formatsSection
                languageSection
            }
            .navigationTitle(L10n.Formats.title)
        }
    }
    
    private var formatsSection: some View {
        Section {
            LabeledContent(L10n.Formats.date, value: formattedDate)
            LabeledContent(L10n.Formats.number, value: formattedNumber)
            LabeledContent(L10n.Formats.currency, value: formattedCurrency)
            LabeledContent(L10n.Formats.distance, value: formattedDistance)
        } header: {
            Text(L10n.Formats.section)
        } footer: {
            Text(L10n.Formats.localeFooter)
        }
    }
    
    private var languageSection: some View {
        Section {
            LabeledContent(L10n.Formats.language, value: currentLanguageName)
        } header: {
            Text(L10n.Formats.languageSection)
        } footer: {
            Text(L10n.Formats.languageFooter)
        }
    }
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.dateStyle = .long
        formatter.timeStyle = .short
        return formatter.string(from: sampleDate)
    }
    
    private var formattedNumber: String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 2
        return formatter.string(from: sampleAmount as NSDecimalNumber) ?? "—"
    }
    
    private var formattedCurrency: String {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .currency
        return formatter.string(from: sampleAmount as NSDecimalNumber) ?? "—"
    }
    
    private var formattedDistance: String {
        let formatter = MeasurementFormatter()
        formatter.locale = locale
        formatter.unitOptions = .naturalScale
        formatter.numberFormatter.maximumFractionDigits = 1
        return formatter.string(from: sampleDistance)
    }
    
    private var currentLanguageName: String {
        let code = locale.language.languageCode?.identifier ?? "—"
        return locale.localizedString(forLanguageCode: code)?.capitalized ?? code
    }
}

#Preview {
    FormatsView()
}
