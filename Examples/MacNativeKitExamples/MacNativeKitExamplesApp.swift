import SwiftUI
import PastePopReferenceExample

@main
struct MacNativeKitExamplesApp: App {
    var body: some Scene {
        WindowGroup("MacNativeKit Examples") {
            TabView {
                PastePopSettingsView(profile: PastePopDesignProfile.profile)
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }

                PastePopHistoryPanel(profile: PastePopDesignProfile.profile)
                    .tabItem {
                        Label("History", systemImage: "clock")
                    }

                PastePopMenuBar(profile: PastePopDesignProfile.profile)
                    .tabItem {
                        Label("Menu", systemImage: "menubar.rectangle")
                    }

                PastePopAppSurfaceExample()
                    .tabItem {
                        Label("Runtime", systemImage: "play.rectangle")
                    }
            }
        }
    }
}
