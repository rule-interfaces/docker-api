import Docker_Engine
import Docker_Engine_Test_Support
import Testing

@Suite
struct `Docker.Engine.API.Laws Tests` {
    @Test
    func `a call printed as a request reads back`() throws {
        #expect(try Docker.Engine.API.Laws.reads(.ping(.get())))
        #expect(try Docker.Engine.API.Laws.reads(.networks(.create(.create(.init(name: "check"))))))
    }
}
