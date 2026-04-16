import Plot
import PlotHTMX
import Testing

@Test func htmxAttributes() {
    let html = Div {
        Text("Hello")
    }
    .hxGet("/api/data")
    .hxTarget("#result")
    .hxSwap(.outerHTML)
    .render()

    #expect(html.contains("hx-get=\"/api/data\""))
    #expect(html.contains("hx-target=\"#result\""))
    #expect(html.contains("hx-swap=\"outerHTML\""))
}

@Test func sseAttributes() {
    let html = Div {
        Text("Live")
    }
    .sseConnect("/events")
    .sseSwap("updated")
    .render()

    #expect(html.contains("sse-connect=\"/events\""))
    #expect(html.contains("sse-swap=\"updated\""))
}

@Test func conditionalAttribute() {
    let active = Div { Text("A") }
        .conditionalAttribute(true, named: "data-active", value: "yes")
        .render()
    let inactive = Div { Text("B") }
        .conditionalAttribute(false, named: "data-active", value: "yes")
        .render()

    #expect(active.contains("data-active=\"yes\""))
    #expect(!inactive.contains("data-active"))
}
