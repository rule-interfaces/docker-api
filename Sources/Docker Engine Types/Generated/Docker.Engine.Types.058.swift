import Coder_Macros
public import JSON
public import JSON_Macros

extension Docker.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MountPoint: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Docker.Engine.MountPoint.TypeValue?
        @Named("Name")
        public var name: String?
        @Named("Source")
        public var source: String?
        @Named("Destination")
        public var destination: String?
        @Named("Driver")
        public var driver: String?
        @Named("Mode")
        public var mode: String?
        @Named("RW")
        public var rw: Bool?
        @Named("Propagation")
        public var propagation: String?

        public init(
            type: Docker.Engine.MountPoint.TypeValue? = nil,
            name: String? = nil,
            source: String? = nil,
            destination: String? = nil,
            driver: String? = nil,
            mode: String? = nil,
            rw: Bool? = nil,
            propagation: String? = nil
        ) {
            self.type = type
            self.name = name
            self.source = source
            self.destination = destination
            self.driver = driver
            self.mode = mode
            self.rw = rw
            self.propagation = propagation
        }
    }
}

extension Docker.Engine.MountPoint.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bind": .bind
            case "cluster": .cluster
            case "image": .image
            case "npipe": .npipe
            case "tmpfs": .tmpfs
            case "volume": .volume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bind: "bind"
        case .cluster: "cluster"
        case .image: "image"
        case .npipe: "npipe"
        case .tmpfs: "tmpfs"
        case .volume: "volume"
        case .other(let value): value
        }
    }
}

extension Docker.Engine.MountPoint {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bind
        case cluster
        case image
        case npipe
        case tmpfs
        case volume
        case other(String)
    }
}
