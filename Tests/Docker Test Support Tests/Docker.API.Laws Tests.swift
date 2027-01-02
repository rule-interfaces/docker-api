import Docker
import Docker_Test_Support
import Synchronization
import Testing

@Suite
struct `Docker.API.Laws Tests` {
    final class Daemon: Sendable {
        // SAFETY: a Mutex, not an actor: it guards only one flag, none across an await.
        let running = Mutex(false)

        func docker() -> Docker.API {
            .process(
                Process.Program(
                    running: .init { input throws(Process.Error) in
                        let command = input.configuration.arguments.dropFirst(2).first.map { "\($0)" }
                        let text = self.running.withLock { running in
                            if command == "run" { running = true }
                            if command == "rm" { running = false }
                            return "\(running)"
                        }
                        return Process.Output(status: .exited(code: 0), stdout: Swift.Array(text.utf8), stderr: [])
                    },
                    path: ["/usr/bin"]
                )
            )
        }
    }

    @Test
    func `a container runs from its start until its removal`() throws {
        let container = Docker.Container(name: "database", image: try OCI.Distribution.Reference("postgres:18"), network: "check")
        #expect(try Docker.API.Laws.runs(container, on: Daemon().docker()))
    }
}
