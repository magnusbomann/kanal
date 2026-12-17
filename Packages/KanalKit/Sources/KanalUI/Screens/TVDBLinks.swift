import KanalCore
import SwiftUI

struct TVDBLinks: View {
    let details: TitleDetails?

    var body: some View {
        if details?.fromTVDB == true {
            #if os(tvOS)
            Text(verbatim: "TheTVDB.com").font(.footnote)
            #else
            Link("TheTVDB", destination: URL(string: "https://thetvdb.com")!)
                .font(.footnote)
            #endif
        }
    }
}
