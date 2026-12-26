import Byte
import Docker_Engine
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Interface
import Standard_Library_Extensions_Test_Support
import Testing

@Suite
struct `Docker.Engine.API Tests` {
    @Test
    func `a ping is asked for with GET and with HEAD under the version of the description`() throws {
        let get = try Docker.Engine.API.router.request(for: .ping(.get()))
        let head = try Docker.Engine.API.router.request(for: .ping(.head()))

        #expect(get.method == .get)
        #expect(head.method == .head)
        #expect(get.target.reference == "/v1.56/_ping")
        #expect(head.target.reference == "/v1.56/_ping")
    }

    @Test
    func `a network is created by a POST of its name as JSON`() throws {
        let create = Docker.Engine.API.Networks.Create.Request.Create(name: "check")
        let request = try Docker.Engine.API.router.request(for: .networks(.create(.create(create))))

        #expect(request.method == .post)
        #expect(request.target.reference == "/v1.56/networks/create")
        #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"Name":"check"}"#)
    }

    @Test(.hang)
    func `a refusal is the status and the message the daemon answered`() async {
        let docker = Docker.Engine.API(sending: { _ in
            HTTP.Router.Response(status: .notFound, content: #"{"message":"no such container"}"#.utf8.map { Byte(bitPattern: $0) })
        })

        await #expect(throws: Docker.Engine.Failure.refused(.notFound, reason: "no such container")) { _ = try await docker.ping.get() }
    }

    @Test(.hang)
    func `a delete of an image with an empty list of platforms is refused before it is sent`() async {
        let docker = Docker.Engine.API(sending: { _ in
            Issue.record("the daemon was asked")
            return HTTP.Router.Response(status: .ok, content: [])
        })

        await #expect(throws: Docker.Engine.Failure.unreadable) { _ = try await docker.images.delete(name: "check", .init(platforms: [])) }
    }
}
