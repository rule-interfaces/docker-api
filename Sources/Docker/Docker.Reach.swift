extension Docker {
    public enum Reach: Sendable, Hashable {
        case nothing

        case machine
    }
}

extension Docker.Reach {
    public static let host = "host.docker.internal"

    var arguments: [Swift.String] {
        switch self {
        case .nothing: ["--network", "none"]
        case .machine: ["--add-host", "\(Self.host):host-gateway"]
        }
    }
}
