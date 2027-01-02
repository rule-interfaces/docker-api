public import Docker

extension Docker.API {
    public enum Laws {}
}

extension Docker.API.Laws {
    public static func runs(
        _ container: Docker.Container,
        on docker: some Docker.API.Interface
    ) throws(Docker.Failure) -> Bool {
        try docker.network(container.network)
        do throws(Docker.Failure) {
            try docker.start(container)
        } catch {
            docker.remove([container.name], network: container.network)
            throw error
        }
        let started = docker.running(container.name)
        docker.remove([container.name], network: container.network)
        return started && !docker.running(container.name)
    }
}
