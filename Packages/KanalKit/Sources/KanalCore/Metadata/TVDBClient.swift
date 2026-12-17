import Foundation

actor TVDBClient {
    private let key: String
    private let language: String
    private let titles: BundledTitleProvider
    private var token: String?
    private var cache: [String: TitleDetails] = [:]

    init(key: String, tag: String) {
        self.key = key
        let code = Locale(identifier: tag).language.languageCode
        titles = BundledTitleProvider(languages: PreferredLanguages.codes(for: [tag]))
        language = ["no", "nb", "nn"].contains(code?.identifier ?? "")
            ? "nor" : code?.identifier(.alpha3) ?? "eng"
    }

    struct Hit: Decodable {
        let tvdb_id: String
        let name: String
        let year: String?
        let translations: [String: String]?
        let overviews: [String: String]?
        let aliases: [String]?
        let image_url: String?
    }

    private struct ResultData<T: Decodable>: Decodable { let data: T }
    private struct Login: Decodable { let token: String }

    private func search(_ title: String, series: Bool, retry: Bool = true) async throws -> [Hit] {
        if token == nil {
            var login = URLRequest(url: URL(string: "https://api4.thetvdb.com/v4/login")!)
            login.httpMethod = "POST"
            login.setValue("application/json", forHTTPHeaderField: "Content-Type")
            login.httpBody = try JSONEncoder().encode(["apikey": key])
            let (data, _) = try await URLSession.shared.data(for: login)
            token = try JSONDecoder().decode(ResultData<Login>.self, from: data).data.token
        }
        var url = URL(string: "https://api4.thetvdb.com/v4/search")!
        url.append(queryItems: [.init(name: "query", value: title),
                                .init(name: "type", value: series ? "series" : "movie")])
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token ?? "")", forHTTPHeaderField: "Authorization")
        let (data, response) = try await URLSession.shared.data(for: request)
        if (response as? HTTPURLResponse)?.statusCode == 401 && retry {
            token = nil
            return try await search(title, series: series, retry: false)
        }
        return try JSONDecoder().decode(ResultData<[Hit]>.self, from: data).data
    }

    func details(title: String, year: Int?, series: Bool) async -> TitleDetails? {
        let id = "\(series)-\(year ?? 0)-\(title)"
        if let saved = cache[id] { return saved }
        let translated = try? await titles.lookup(name: title, year: year, isSeries: series).first?.canonicalName
        let query = translated ?? title
        guard !title.isEmpty, let hits = try? await search(query, series: series),
              let result = resolve(hits, title: query, year: year, series: series) else { return nil }
        cache[id] = result
        return result
    }

    func resolve(_ hits: [Hit], title: String, year: Int?, series: Bool) -> TitleDetails? {
        func normalized(_ value: String) -> String {
            value.lowercased().filter { $0.isLetter || $0.isNumber }
        }
        let query = normalized(title)
        let matches = hits.filter { hit in
            let names = [hit.name] + (hit.aliases ?? []) + Array((hit.translations ?? [:]).values)
            return names.contains { normalized($0) == query }
        }
        guard !query.isEmpty, let hit = matches.first(where: { year == nil || $0.year == year.map(String.init) }),
              let id = Int(hit.tvdb_id) else { return nil }
        func localized(_ values: [String: String]?) -> String? {
            [language, "eng"].compactMap { values?[$0]?.trimmingCharacters(in: .whitespacesAndNewlines) }
                .first { !$0.isEmpty }
        }
        let overview = localized(hit.overviews)
        var result = TitleDetails(id: id, isSeries: series, title: localized(hit.translations) ?? hit.name,
                                  overview: overview, year: hit.year.flatMap(Int.init))
        result.tvdbPoster = hit.image_url
        result.fromTVDB = true
        return result
    }
}
