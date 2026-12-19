import Testing
@testable import SideInstaller

@Suite("Tools search")
struct ToolsSearchTests {
    @Test("Opening and typing do not change the submitted filter")
    func editWithoutFiltering() {
        var state = ToolsSearchState()
        state.open()
        state.draft = "battery"
        #expect(state.isPresented)
        #expect(!state.hasQuery)
        #expect(state.matches("Network tools"))
    }

    @Test("Submit preserves the text and matches all words, independent of case")
    func submit() {
        var state = ToolsSearchState()
        state.open()
        state.draft = "  BATTERY diagnostics  "
        state.submit()
        #expect(!state.isPresented)
        #expect(state.hasQuery)
        #expect(state.query == "BATTERY diagnostics")
        #expect(state.matches("Battery diagnostics Charge and thermal status"))
        #expect(!state.matches("Network tools"))
    }

    @Test("Reopening, cancelling, clearing and blank submission")
    func reset() {
        var state = ToolsSearchState()
        state.open()
        state.draft = "device"
        state.submit()
        state.open()
        #expect(state.draft == "device")
        state.draft = "changed"
        state.cancel()
        #expect(state.query == "device")
        #expect(state.draft == "device")
        state.clear()
        #expect(!state.hasQuery)
        #expect(state.matches("Everything"))
        state.open()
        state.draft = "   "
        state.submit()
        #expect(!state.hasQuery)
        #expect(!state.isPresented)
    }
    @Test("Tools and My apps keep independent filters")
    func independentTabs() {
        var tools = ToolsSearchState()
        var apps = ToolsSearchState()
        tools.open()
        tools.draft = "battery"
        tools.submit()
        apps.open()
        apps.draft = "spotify"
        apps.submit()
        #expect(tools.query == "battery")
        #expect(apps.query == "spotify")
        apps.clear()
        #expect(tools.hasQuery)
        #expect(!apps.hasQuery)
    }
}
