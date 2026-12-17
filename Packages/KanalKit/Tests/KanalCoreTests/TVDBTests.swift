import Foundation
import Testing
@testable import KanalCore

struct TVDBTests {
    @Test func languagesAndYear() async {
        let hit = TVDBClient.Hit(tvdb_id: "89", name: "Frozen", year: "2013",
            translations: ["nor": "Frost"], overviews: ["eng": "English", "nor": "Norsk", "fra": " "],
            aliases: nil, image_url: nil)
        for tag in ["nb-NO", "nn", "no", "en-NO", "fr"] {
            let client = TVDBClient(key: "", tag: tag)
            let result = await client.resolve([hit], title: "Frost", year: 2013, series: false)
            #expect(result?.overview == (tag.hasPrefix("n") ? "Norsk" : "English"))
            let wrongYear = await client.resolve([hit], title: "Frost", year: 1990, series: false)
            #expect(wrongYear == nil)
        }
    }

    @Test func liveSample() async throws {
        guard let file = ProcessInfo.processInfo.environment["KANAL_TVDB_TEST_FILE"] else { return }
        let client = TVDBClient(key: try String(contentsOfFile: file, encoding: .utf8).trimmingCharacters(in: .whitespacesAndNewlines), tag: "nb-NO")
        for (name, year, series) in [("SKAM",2015,true),("Inception",2010,false),("Frost",2013,false),("Breaking Bad",2008,true),("Stranger Things",2016,true),("Interstellar",2014,false)] {
            let result = await client.details(title: name, year: year, series: series)
            #expect(result?.overview != nil)
            if name == "Frost" { #expect(result?.id == 89) }
        }
    }
}
