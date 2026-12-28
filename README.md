# docker-api

An unofficial interface for the Docker API. Not affiliated with or endorsed by Docker.

Docker's API, for Swift

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/docker-api", branch: "main")`
- `.product(name: "Docker", package: "docker-api")`
- `.product(name: "Docker Release", package: "docker-api")`, which needs `traits: ["Release"]` on the `.package` line
- `.product(name: "Docker Engine", package: "docker-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Products

- `Docker` (library)
- `Docker Release` (library)
- `Docker Engine` (library)

## Traits

- `Release`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Docker

- `Docker` (enum)
- `Docker.API` (struct)
- `Docker.API.Interface` (protocol)
- `Docker.Container` (struct)
- `Docker.Failure` (struct)
- `Docker.Reach` (enum)

### Docker_Engine

- `Docker.Engine.API` (typealias)
- `Docker.Engine.Path` (struct)
- `Docker.Engine.Path.Auth` (struct)
- `Docker.Engine.Path.Build` (struct)
- `Docker.Engine.Path.Build.Prune` (struct)
- `Docker.Engine.Path.Commit` (struct)
- `Docker.Engine.Path.Configs` (struct)
- `Docker.Engine.Path.Configs.Create` (struct)
- `Docker.Engine.Path.Configs.Item` (struct)
- `Docker.Engine.Path.Containers` (struct)
- `Docker.Engine.Path.Containers.Create` (struct)
- `Docker.Engine.Path.Containers.Item` (struct)
- `Docker.Engine.Path.Containers.Item.Archive` (struct)
- `Docker.Engine.Path.Containers.Item.Attach` (struct)
- `Docker.Engine.Path.Containers.Item.Attach.Ws` (struct)
- `Docker.Engine.Path.Containers.Item.Changes` (struct)
- `Docker.Engine.Path.Containers.Item.Export` (struct)
- `Docker.Engine.Path.Containers.Item.Json` (struct)
- `Docker.Engine.Path.Containers.Item.Logs` (struct)
- `Docker.Engine.Path.Containers.Item.Stats` (struct)
- `Docker.Engine.Path.Containers.Item.Top` (struct)
- `Docker.Engine.Path.Containers.Json` (struct)
- `Docker.Engine.Path.Containers.Prune` (struct)
- `Docker.Engine.Path.Distribution` (struct)
- `Docker.Engine.Path.Distribution.Item` (struct)
- `Docker.Engine.Path.Distribution.Item.Json` (struct)
- `Docker.Engine.Path.Events` (struct)
- `Docker.Engine.Path.Exec` (struct)
- `Docker.Engine.Path.Exec.Item` (struct)
- `Docker.Engine.Path.Exec.Item.Json` (struct)
- `Docker.Engine.Path.Images` (struct)
- `Docker.Engine.Path.Images.Create` (struct)
- `Docker.Engine.Path.Images.Get` (struct)
- `Docker.Engine.Path.Images.Item` (struct)
- `Docker.Engine.Path.Images.Item.Attestations` (struct)
- `Docker.Engine.Path.Images.Item.Get` (struct)
- `Docker.Engine.Path.Images.Item.History` (struct)
- `Docker.Engine.Path.Images.Item.Json` (struct)
- `Docker.Engine.Path.Images.Json` (struct)
- `Docker.Engine.Path.Images.Load` (struct)
- `Docker.Engine.Path.Images.Prune` (struct)
- `Docker.Engine.Path.Images.Search` (struct)
- `Docker.Engine.Path.Info` (struct)
- `Docker.Engine.Path.Networks` (struct)
- `Docker.Engine.Path.Networks.Create` (struct)
- `Docker.Engine.Path.Networks.Item` (struct)
- `Docker.Engine.Path.Networks.Prune` (struct)
- `Docker.Engine.Path.Nodes` (struct)
- `Docker.Engine.Path.Nodes.Item` (struct)
- `Docker.Engine.Path.Ping` (struct)
- `Docker.Engine.Path.Plugins` (struct)
- `Docker.Engine.Path.Plugins.Create` (struct)
- `Docker.Engine.Path.Plugins.Item` (struct)
- `Docker.Engine.Path.Plugins.Item.Json` (struct)
- `Docker.Engine.Path.Plugins.Privileges` (struct)
- `Docker.Engine.Path.Plugins.Pull` (struct)
- `Docker.Engine.Path.Secrets` (struct)
- `Docker.Engine.Path.Secrets.Create` (struct)
- `Docker.Engine.Path.Secrets.Item` (struct)
- `Docker.Engine.Path.Services` (struct)
- `Docker.Engine.Path.Services.Create` (struct)
- `Docker.Engine.Path.Services.Item` (struct)
- `Docker.Engine.Path.Services.Item.Logs` (struct)
- `Docker.Engine.Path.Session` (struct)
- `Docker.Engine.Path.Swarm` (struct)
- `Docker.Engine.Path.Swarm.Init` (struct)
- `Docker.Engine.Path.Swarm.Join` (struct)
- `Docker.Engine.Path.Swarm.Leave` (struct)
- `Docker.Engine.Path.Swarm.Unlock` (struct)
- `Docker.Engine.Path.Swarm.Unlockkey` (struct)
- `Docker.Engine.Path.Swarm.Update` (struct)
- `Docker.Engine.Path.System` (struct)
- `Docker.Engine.Path.System.Df` (struct)
- `Docker.Engine.Path.Tasks` (struct)
- `Docker.Engine.Path.Tasks.Item` (struct)
- `Docker.Engine.Path.Tasks.Item.Logs` (struct)
- `Docker.Engine.Path.Version` (struct)
- `Docker.Engine.Path.Volumes` (struct)
- `Docker.Engine.Path.Volumes.Create` (struct)
- `Docker.Engine.Path.Volumes.Item` (struct)
- `Docker.Engine.Path.Volumes.Prune` (struct)
- `DockerEngineContracts` (enum)
- `DockerEngineContracts.API` (struct)
- `DockerEngineContracts.API.Auth` (struct)
- `DockerEngineContracts.API.Auth.Interface` (protocol)
- `DockerEngineContracts.API.Auth.Request` (enum)
- `DockerEngineContracts.API.Auth.Request.Create` (struct)
- `DockerEngineContracts.API.Build` (struct)
- `DockerEngineContracts.API.Build.Interface` (protocol)
- `DockerEngineContracts.API.Build.Prune` (struct)
- `DockerEngineContracts.API.Build.Prune.Interface` (protocol)
- `DockerEngineContracts.API.Build.Prune.Reply` (enum)
- `DockerEngineContracts.API.Build.Prune.Reply.Create` (struct)
- `DockerEngineContracts.API.Build.Prune.Request` (enum)
- `DockerEngineContracts.API.Build.Prune.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Build.Request` (enum)
- `DockerEngineContracts.API.Build.Request.CreateHeaders` (struct)
- `DockerEngineContracts.API.Build.Request.CreateHeaders.Values` (struct)
- `DockerEngineContracts.API.Build.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Build.Request.CreateQuery.Version` (enum)
- `DockerEngineContracts.API.Commit` (struct)
- `DockerEngineContracts.API.Commit.Interface` (protocol)
- `DockerEngineContracts.API.Commit.Request` (enum)
- `DockerEngineContracts.API.Commit.Request.Create` (struct)
- `DockerEngineContracts.API.Commit.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Configs` (struct)
- `DockerEngineContracts.API.Configs.Create` (struct)
- `DockerEngineContracts.API.Configs.Create.Interface` (protocol)
- `DockerEngineContracts.API.Configs.Create.Request` (enum)
- `DockerEngineContracts.API.Configs.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Configs.Interface` (protocol)
- `DockerEngineContracts.API.Configs.Request` (enum)
- `DockerEngineContracts.API.Configs.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Configs.Request.Update` (struct)
- `DockerEngineContracts.API.Configs.Request.UpdateQuery` (struct)
- `DockerEngineContracts.API.Containers` (struct)
- `DockerEngineContracts.API.Containers.Archive` (struct)
- `DockerEngineContracts.API.Containers.Archive.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Archive.Reply` (enum)
- `DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders` (struct)
- `DockerEngineContracts.API.Containers.Archive.Reply.HeadHeaders.Values` (struct)
- `DockerEngineContracts.API.Containers.Archive.Request` (enum)
- `DockerEngineContracts.API.Containers.Archive.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Containers.Archive.Request.HeadQuery` (struct)
- `DockerEngineContracts.API.Containers.Archive.Request.ReplaceQuery` (struct)
- `DockerEngineContracts.API.Containers.Attach` (struct)
- `DockerEngineContracts.API.Containers.Attach.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Attach.RequestValues` (enum)
- `DockerEngineContracts.API.Containers.Attach.RequestValues.CallAsFunctionQuery` (struct)
- `DockerEngineContracts.API.Containers.Attach.Ws` (struct)
- `DockerEngineContracts.API.Containers.Attach.Ws.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Attach.Ws.Request` (enum)
- `DockerEngineContracts.API.Containers.Attach.Ws.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Containers.Changes` (struct)
- `DockerEngineContracts.API.Containers.Changes.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Create` (struct)
- `DockerEngineContracts.API.Containers.Create.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Create.Request` (enum)
- `DockerEngineContracts.API.Containers.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Containers.Create.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Containers.Export` (struct)
- `DockerEngineContracts.API.Containers.Export.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Json` (struct)
- `DockerEngineContracts.API.Containers.Json.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Json.Request` (enum)
- `DockerEngineContracts.API.Containers.Json.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Containers.Json.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Containers.Logs` (struct)
- `DockerEngineContracts.API.Containers.Logs.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Logs.Request` (enum)
- `DockerEngineContracts.API.Containers.Logs.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Containers.Prune` (struct)
- `DockerEngineContracts.API.Containers.Prune.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Prune.Reply` (enum)
- `DockerEngineContracts.API.Containers.Prune.Reply.Create` (struct)
- `DockerEngineContracts.API.Containers.Prune.Request` (enum)
- `DockerEngineContracts.API.Containers.Prune.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Containers.Request` (enum)
- `DockerEngineContracts.API.Containers.Request.DeleteQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.Exec` (struct)
- `DockerEngineContracts.API.Containers.Request.KillQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.RenameQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.ResizeQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.RestartQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.StartQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.StopQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.Update` (struct)
- `DockerEngineContracts.API.Containers.Request.Update.BlkioWeightDevice` (struct)
- `DockerEngineContracts.API.Containers.Request.Update.Ulimits` (struct)
- `DockerEngineContracts.API.Containers.Request.WaitQuery` (struct)
- `DockerEngineContracts.API.Containers.Request.WaitQuery.Condition` (enum)
- `DockerEngineContracts.API.Containers.Stats` (struct)
- `DockerEngineContracts.API.Containers.Stats.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Stats.Request` (enum)
- `DockerEngineContracts.API.Containers.Stats.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Containers.Top` (struct)
- `DockerEngineContracts.API.Containers.Top.Interface` (protocol)
- `DockerEngineContracts.API.Containers.Top.Request` (enum)
- `DockerEngineContracts.API.Containers.Top.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Distribution` (struct)
- `DockerEngineContracts.API.Distribution.Interface` (protocol)
- `DockerEngineContracts.API.Distribution.Json` (struct)
- `DockerEngineContracts.API.Distribution.Json.Interface` (protocol)
- `DockerEngineContracts.API.Events` (struct)
- `DockerEngineContracts.API.Events.GetStream.Part` (typealias)
- `DockerEngineContracts.API.Events.Interface` (protocol)
- `DockerEngineContracts.API.Events.Request` (enum)
- `DockerEngineContracts.API.Events.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Exec` (struct)
- `DockerEngineContracts.API.Exec.Interface` (protocol)
- `DockerEngineContracts.API.Exec.Json` (struct)
- `DockerEngineContracts.API.Exec.Json.Interface` (protocol)
- `DockerEngineContracts.API.Exec.Json.Reply` (enum)
- `DockerEngineContracts.API.Exec.Json.Reply.Get` (struct)
- `DockerEngineContracts.API.Exec.Request` (enum)
- `DockerEngineContracts.API.Exec.Request.ResizeQuery` (struct)
- `DockerEngineContracts.API.Exec.Request.Start` (struct)
- `DockerEngineContracts.API.Images` (struct)
- `DockerEngineContracts.API.Images.Attestations` (struct)
- `DockerEngineContracts.API.Images.Attestations.Interface` (protocol)
- `DockerEngineContracts.API.Images.Attestations.Request` (enum)
- `DockerEngineContracts.API.Images.Attestations.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Images.Create` (struct)
- `DockerEngineContracts.API.Images.Create.Interface` (protocol)
- `DockerEngineContracts.API.Images.Create.Request` (enum)
- `DockerEngineContracts.API.Images.Create.Request.CreateHeaders` (struct)
- `DockerEngineContracts.API.Images.Create.Request.CreateHeaders.Values` (struct)
- `DockerEngineContracts.API.Images.Create.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Images.Get` (struct)
- `DockerEngineContracts.API.Images.Get.Interface` (protocol)
- `DockerEngineContracts.API.Images.Get.Request` (enum)
- `DockerEngineContracts.API.Images.Get.Request.GetNameQuery` (struct)
- `DockerEngineContracts.API.Images.Get.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Images.History` (struct)
- `DockerEngineContracts.API.Images.History.Interface` (protocol)
- `DockerEngineContracts.API.Images.History.Request` (enum)
- `DockerEngineContracts.API.Images.History.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Images.Interface` (protocol)
- `DockerEngineContracts.API.Images.Json` (struct)
- `DockerEngineContracts.API.Images.Json.Interface` (protocol)
- `DockerEngineContracts.API.Images.Json.Request` (enum)
- `DockerEngineContracts.API.Images.Json.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Images.Json.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Images.Load` (struct)
- `DockerEngineContracts.API.Images.Load.Interface` (protocol)
- `DockerEngineContracts.API.Images.Load.Request` (enum)
- `DockerEngineContracts.API.Images.Load.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Images.Prune` (struct)
- `DockerEngineContracts.API.Images.Prune.Interface` (protocol)
- `DockerEngineContracts.API.Images.Prune.Reply` (enum)
- `DockerEngineContracts.API.Images.Prune.Reply.Create` (struct)
- `DockerEngineContracts.API.Images.Prune.Request` (enum)
- `DockerEngineContracts.API.Images.Prune.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Images.Request` (enum)
- `DockerEngineContracts.API.Images.Request.DeleteQuery` (struct)
- `DockerEngineContracts.API.Images.Request.PushHeaders` (struct)
- `DockerEngineContracts.API.Images.Request.PushHeaders.Values` (struct)
- `DockerEngineContracts.API.Images.Request.PushQuery` (struct)
- `DockerEngineContracts.API.Images.Request.TagQuery` (struct)
- `DockerEngineContracts.API.Images.Search` (struct)
- `DockerEngineContracts.API.Images.Search.Interface` (protocol)
- `DockerEngineContracts.API.Images.Search.Reply` (enum)
- `DockerEngineContracts.API.Images.Search.Reply.List` (struct)
- `DockerEngineContracts.API.Images.Search.Request` (enum)
- `DockerEngineContracts.API.Images.Search.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Info` (struct)
- `DockerEngineContracts.API.Info.Interface` (protocol)
- `DockerEngineContracts.API.Interface` (protocol)
- `DockerEngineContracts.API.Networks` (struct)
- `DockerEngineContracts.API.Networks.Create` (struct)
- `DockerEngineContracts.API.Networks.Create.Interface` (protocol)
- `DockerEngineContracts.API.Networks.Create.Request` (enum)
- `DockerEngineContracts.API.Networks.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Networks.Interface` (protocol)
- `DockerEngineContracts.API.Networks.Prune` (struct)
- `DockerEngineContracts.API.Networks.Prune.Interface` (protocol)
- `DockerEngineContracts.API.Networks.Prune.Reply` (enum)
- `DockerEngineContracts.API.Networks.Prune.Reply.Create` (struct)
- `DockerEngineContracts.API.Networks.Prune.Request` (enum)
- `DockerEngineContracts.API.Networks.Prune.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Networks.Request` (enum)
- `DockerEngineContracts.API.Networks.Request.Connect` (struct)
- `DockerEngineContracts.API.Networks.Request.Disconnect` (struct)
- `DockerEngineContracts.API.Networks.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Networks.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Nodes` (struct)
- `DockerEngineContracts.API.Nodes.Interface` (protocol)
- `DockerEngineContracts.API.Nodes.Request` (enum)
- `DockerEngineContracts.API.Nodes.Request.DeleteQuery` (struct)
- `DockerEngineContracts.API.Nodes.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Nodes.Request.Update` (struct)
- `DockerEngineContracts.API.Nodes.Request.Update.Availability` (enum)
- `DockerEngineContracts.API.Nodes.Request.Update.Role` (enum)
- `DockerEngineContracts.API.Nodes.Request.UpdateQuery` (struct)
- `DockerEngineContracts.API.Ping` (struct)
- `DockerEngineContracts.API.Ping.Interface` (protocol)
- `DockerEngineContracts.API.Ping.Reply` (enum)
- `DockerEngineContracts.API.Ping.Reply.GetHeaders` (struct)
- `DockerEngineContracts.API.Ping.Reply.GetHeaders.Values` (struct)
- `DockerEngineContracts.API.Ping.Reply.GetHeaders.Values.Swarm` (enum)
- `DockerEngineContracts.API.Ping.Reply.HeadHeaders` (struct)
- `DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values` (struct)
- `DockerEngineContracts.API.Ping.Reply.HeadHeaders.Values.Swarm` (enum)
- `DockerEngineContracts.API.Plugins` (struct)
- `DockerEngineContracts.API.Plugins.Create` (struct)
- `DockerEngineContracts.API.Plugins.Create.Interface` (protocol)
- `DockerEngineContracts.API.Plugins.Create.Request` (enum)
- `DockerEngineContracts.API.Plugins.Create.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Plugins.Interface` (protocol)
- `DockerEngineContracts.API.Plugins.Json` (struct)
- `DockerEngineContracts.API.Plugins.Json.Interface` (protocol)
- `DockerEngineContracts.API.Plugins.Privileges` (struct)
- `DockerEngineContracts.API.Plugins.Privileges.Interface` (protocol)
- `DockerEngineContracts.API.Plugins.Privileges.Request` (enum)
- `DockerEngineContracts.API.Plugins.Privileges.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Plugins.Pull` (struct)
- `DockerEngineContracts.API.Plugins.Pull.Interface` (protocol)
- `DockerEngineContracts.API.Plugins.Pull.Request` (enum)
- `DockerEngineContracts.API.Plugins.Pull.Request.CreateHeaders` (struct)
- `DockerEngineContracts.API.Plugins.Pull.Request.CreateHeaders.Values` (struct)
- `DockerEngineContracts.API.Plugins.Pull.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Plugins.Request` (enum)
- `DockerEngineContracts.API.Plugins.Request.DeleteQuery` (struct)
- `DockerEngineContracts.API.Plugins.Request.DisableQuery` (struct)
- `DockerEngineContracts.API.Plugins.Request.EnableQuery` (struct)
- `DockerEngineContracts.API.Plugins.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Plugins.Request.UpgradeHeaders` (struct)
- `DockerEngineContracts.API.Plugins.Request.UpgradeHeaders.Values` (struct)
- `DockerEngineContracts.API.Plugins.Request.UpgradeQuery` (struct)
- `DockerEngineContracts.API.Secrets` (struct)
- `DockerEngineContracts.API.Secrets.Create` (struct)
- `DockerEngineContracts.API.Secrets.Create.Interface` (protocol)
- `DockerEngineContracts.API.Secrets.Create.Request` (enum)
- `DockerEngineContracts.API.Secrets.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Secrets.Interface` (protocol)
- `DockerEngineContracts.API.Secrets.Request` (enum)
- `DockerEngineContracts.API.Secrets.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Secrets.Request.Update` (struct)
- `DockerEngineContracts.API.Secrets.Request.UpdateQuery` (struct)
- `DockerEngineContracts.API.Services` (struct)
- `DockerEngineContracts.API.Services.Create` (struct)
- `DockerEngineContracts.API.Services.Create.Interface` (protocol)
- `DockerEngineContracts.API.Services.Create.Request` (enum)
- `DockerEngineContracts.API.Services.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.Mode` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.Mode.Replicated` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.Mode.ReplicatedJob` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.FailureAction` (enum)
- `DockerEngineContracts.API.Services.Create.Request.Create.RollbackConfig.Order` (enum)
- `DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig` (struct)
- `DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.FailureAction` (enum)
- `DockerEngineContracts.API.Services.Create.Request.Create.UpdateConfig.Order` (enum)
- `DockerEngineContracts.API.Services.Create.Request.CreateHeaders` (struct)
- `DockerEngineContracts.API.Services.Create.Request.CreateHeaders.Values` (struct)
- `DockerEngineContracts.API.Services.Interface` (protocol)
- `DockerEngineContracts.API.Services.Logs` (struct)
- `DockerEngineContracts.API.Services.Logs.Interface` (protocol)
- `DockerEngineContracts.API.Services.Logs.Request` (enum)
- `DockerEngineContracts.API.Services.Logs.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Services.Request` (enum)
- `DockerEngineContracts.API.Services.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Services.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Services.Request.Update` (struct)
- `DockerEngineContracts.API.Services.Request.Update.Mode` (struct)
- `DockerEngineContracts.API.Services.Request.Update.Mode.Replicated` (struct)
- `DockerEngineContracts.API.Services.Request.Update.Mode.ReplicatedJob` (struct)
- `DockerEngineContracts.API.Services.Request.Update.RollbackConfig` (struct)
- `DockerEngineContracts.API.Services.Request.Update.RollbackConfig.FailureAction` (enum)
- `DockerEngineContracts.API.Services.Request.Update.RollbackConfig.Order` (enum)
- `DockerEngineContracts.API.Services.Request.Update.UpdateConfig` (struct)
- `DockerEngineContracts.API.Services.Request.Update.UpdateConfig.FailureAction` (enum)
- `DockerEngineContracts.API.Services.Request.Update.UpdateConfig.Order` (enum)
- `DockerEngineContracts.API.Services.Request.UpdateHeaders` (struct)
- `DockerEngineContracts.API.Services.Request.UpdateHeaders.Values` (struct)
- `DockerEngineContracts.API.Services.Request.UpdateQuery` (struct)
- `DockerEngineContracts.API.Services.Request.UpdateQuery.RegistryAuthFrom` (enum)
- `DockerEngineContracts.API.Session` (struct)
- `DockerEngineContracts.API.Session.Interface` (protocol)
- `DockerEngineContracts.API.Swarm` (struct)
- `DockerEngineContracts.API.Swarm.Init` (struct)
- `DockerEngineContracts.API.Swarm.Init.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Init.Request` (enum)
- `DockerEngineContracts.API.Swarm.Init.Request.Create` (struct)
- `DockerEngineContracts.API.Swarm.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Join` (struct)
- `DockerEngineContracts.API.Swarm.Join.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Join.Request` (enum)
- `DockerEngineContracts.API.Swarm.Join.Request.Create` (struct)
- `DockerEngineContracts.API.Swarm.Leave` (struct)
- `DockerEngineContracts.API.Swarm.Leave.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Leave.Request` (enum)
- `DockerEngineContracts.API.Swarm.Leave.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Swarm.Unlock` (struct)
- `DockerEngineContracts.API.Swarm.Unlock.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Unlock.Request` (enum)
- `DockerEngineContracts.API.Swarm.Unlock.Request.Create` (struct)
- `DockerEngineContracts.API.Swarm.Unlockkey` (struct)
- `DockerEngineContracts.API.Swarm.Unlockkey.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Unlockkey.Reply` (enum)
- `DockerEngineContracts.API.Swarm.Unlockkey.Reply.Get` (struct)
- `DockerEngineContracts.API.Swarm.Update` (struct)
- `DockerEngineContracts.API.Swarm.Update.Interface` (protocol)
- `DockerEngineContracts.API.Swarm.Update.Request` (enum)
- `DockerEngineContracts.API.Swarm.Update.Request.Create` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.CAConfig.ExternalCAs.ProtocolValue` (enum)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.Dispatcher` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.EncryptionConfig` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.Orchestration` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.Raft` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.Create.TaskDefaults.LogDriver` (struct)
- `DockerEngineContracts.API.Swarm.Update.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.System` (struct)
- `DockerEngineContracts.API.System.Df` (struct)
- `DockerEngineContracts.API.System.Df.Interface` (protocol)
- `DockerEngineContracts.API.System.Df.Reply` (enum)
- `DockerEngineContracts.API.System.Df.Reply.Get` (struct)
- `DockerEngineContracts.API.System.Df.Request` (enum)
- `DockerEngineContracts.API.System.Df.Request.GetQuery` (struct)
- `DockerEngineContracts.API.System.Df.Request.GetQuery.TypeValue` (enum)
- `DockerEngineContracts.API.System.Interface` (protocol)
- `DockerEngineContracts.API.Tasks` (struct)
- `DockerEngineContracts.API.Tasks.Interface` (protocol)
- `DockerEngineContracts.API.Tasks.Logs` (struct)
- `DockerEngineContracts.API.Tasks.Logs.Interface` (protocol)
- `DockerEngineContracts.API.Tasks.Logs.Request` (enum)
- `DockerEngineContracts.API.Tasks.Logs.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Tasks.Request` (enum)
- `DockerEngineContracts.API.Tasks.Request.ListQuery` (struct)
- `DockerEngineContracts.API.Version` (struct)
- `DockerEngineContracts.API.Version.Interface` (protocol)
- `DockerEngineContracts.API.Volumes` (struct)
- `DockerEngineContracts.API.Volumes.Create` (struct)
- `DockerEngineContracts.API.Volumes.Create.Interface` (protocol)
- `DockerEngineContracts.API.Volumes.Create.Request` (enum)
- `DockerEngineContracts.API.Volumes.Create.Request.Create` (struct)
- `DockerEngineContracts.API.Volumes.Interface` (protocol)
- `DockerEngineContracts.API.Volumes.Prune` (struct)
- `DockerEngineContracts.API.Volumes.Prune.Interface` (protocol)
- `DockerEngineContracts.API.Volumes.Prune.Reply` (enum)
- `DockerEngineContracts.API.Volumes.Prune.Reply.Create` (struct)
- `DockerEngineContracts.API.Volumes.Prune.Request` (enum)
- `DockerEngineContracts.API.Volumes.Prune.Request.CreateQuery` (struct)
- `DockerEngineContracts.API.Volumes.Request` (enum)
- `DockerEngineContracts.API.Volumes.Request.DeleteQuery` (struct)
- `DockerEngineContracts.API.Volumes.Request.GetQuery` (struct)
- `DockerEngineContracts.API.Volumes.Request.Replace` (struct)
- `DockerEngineContracts.API.Volumes.Request.ReplaceQuery` (struct)

### Docker_Engine_Types

- `Docker.Engine` (enum)
- `Docker.Engine.AttestationStatement` (struct)
- `Docker.Engine.AuthResponse` (struct)
- `Docker.Engine.BuildCacheDiskUsage` (struct)
- `Docker.Engine.BuildIdentity` (struct)
- `Docker.Engine.ClusterInfo` (struct)
- `Docker.Engine.ClusterVolume` (struct)
- `Docker.Engine.ClusterVolume.Info` (struct)
- `Docker.Engine.ClusterVolume.PublishStatus` (struct)
- `Docker.Engine.ClusterVolume.PublishStatus.State` (enum)
- `Docker.Engine.ClusterVolumeSpec` (struct)
- `Docker.Engine.ClusterVolumeSpec.AccessMode` (struct)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.AccessibilityRequirements` (struct)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.Availability` (enum)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.CapacityRange` (struct)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.Scope` (enum)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.Secrets` (struct)
- `Docker.Engine.ClusterVolumeSpec.AccessMode.Sharing` (enum)
- `Docker.Engine.Commit` (struct)
- `Docker.Engine.Config` (struct)
- `Docker.Engine.ConfigReference` (struct)
- `Docker.Engine.ConfigSpec` (struct)
- `Docker.Engine.ContainerBlkioStatEntry` (struct)
- `Docker.Engine.ContainerBlkioStats` (struct)
- `Docker.Engine.ContainerCPUStats` (struct)
- `Docker.Engine.ContainerCPUUsage` (struct)
- `Docker.Engine.ContainerConfig` (struct)
- `Docker.Engine.ContainerCreateResponse` (struct)
- `Docker.Engine.ContainerInspectResponse` (struct)
- `Docker.Engine.ContainerMemoryStats` (struct)
- `Docker.Engine.ContainerNetworkStats` (struct)
- `Docker.Engine.ContainerPidsStats` (struct)
- `Docker.Engine.ContainerState` (struct)
- `Docker.Engine.ContainerState.Status` (enum)
- `Docker.Engine.ContainerStatsResponse` (struct)
- `Docker.Engine.ContainerStatus` (struct)
- `Docker.Engine.ContainerStorageStats` (struct)
- `Docker.Engine.ContainerSummary` (struct)
- `Docker.Engine.ContainerSummary.Health` (struct)
- `Docker.Engine.ContainerSummary.Health.Status` (enum)
- `Docker.Engine.ContainerSummary.HostConfig` (struct)
- `Docker.Engine.ContainerSummary.NetworkSettings` (struct)
- `Docker.Engine.ContainerSummary.State` (enum)
- `Docker.Engine.ContainerThrottlingData` (struct)
- `Docker.Engine.ContainerTopResponse` (struct)
- `Docker.Engine.ContainerUpdateResponse` (struct)
- `Docker.Engine.ContainerWaitExitError` (struct)
- `Docker.Engine.ContainerWaitResponse` (struct)
- `Docker.Engine.ContainerdInfo` (struct)
- `Docker.Engine.ContainerdInfo.Namespaces` (struct)
- `Docker.Engine.ContainersDiskUsage` (struct)
- `Docker.Engine.DeviceInfo` (struct)
- `Docker.Engine.DeviceMapping` (struct)
- `Docker.Engine.DeviceRequest` (struct)
- `Docker.Engine.DistributionInspect` (struct)
- `Docker.Engine.Driver` (struct)
- `Docker.Engine.DriverData` (struct)
- `Docker.Engine.EndpointIPAMConfig` (struct)
- `Docker.Engine.EndpointPortConfig` (struct)
- `Docker.Engine.EndpointPortConfig.ProtocolValue` (enum)
- `Docker.Engine.EndpointPortConfig.PublishMode` (enum)
- `Docker.Engine.EndpointResource` (struct)
- `Docker.Engine.EndpointSettings` (struct)
- `Docker.Engine.EndpointSpec` (struct)
- `Docker.Engine.EndpointSpec.Mode` (enum)
- `Docker.Engine.EngineDescription` (struct)
- `Docker.Engine.EngineDescription.Plugins` (struct)
- `Docker.Engine.EventActor` (struct)
- `Docker.Engine.EventMessage` (struct)
- `Docker.Engine.EventMessage.Scope` (enum)
- `Docker.Engine.EventMessage.TypeValue` (enum)
- `Docker.Engine.Failure` (enum)
- `Docker.Engine.Failure.Explanation` (struct)
- `Docker.Engine.Failure.Refusal` (struct)
- `Docker.Engine.Failure.Refusal.Body` (typealias)
- `Docker.Engine.Failure.Refusal.Buffer` (typealias)
- `Docker.Engine.Failure.Refusal.Failure` (typealias)
- `Docker.Engine.Failure.Refusal.Input` (typealias)
- `Docker.Engine.Failure.Refusal.Output` (typealias)
- `Docker.Engine.FilesystemChange` (struct)
- `Docker.Engine.FirewallInfo` (struct)
- `Docker.Engine.Health` (struct)
- `Docker.Engine.Health.Status` (enum)
- `Docker.Engine.HealthConfig` (struct)
- `Docker.Engine.HealthcheckResult` (struct)
- `Docker.Engine.HostConfig` (struct)
- `Docker.Engine.HostConfig.BlkioWeightDevice` (struct)
- `Docker.Engine.HostConfig.CgroupnsMode` (enum)
- `Docker.Engine.HostConfig.Isolation` (enum)
- `Docker.Engine.HostConfig.LogConfig` (struct)
- `Docker.Engine.HostConfig.LogConfig.TypeValue` (enum)
- `Docker.Engine.HostConfig.Ulimits` (struct)
- `Docker.Engine.IDResponse` (struct)
- `Docker.Engine.IPAM` (struct)
- `Docker.Engine.IPAMConfig` (struct)
- `Docker.Engine.IPAMStatus` (struct)
- `Docker.Engine.Identity` (struct)
- `Docker.Engine.ImageConfig` (struct)
- `Docker.Engine.ImageDeleteResponseItem` (struct)
- `Docker.Engine.ImageHistoryResponseItem` (struct)
- `Docker.Engine.ImageInspect` (struct)
- `Docker.Engine.ImageInspect.Metadata` (struct)
- `Docker.Engine.ImageInspect.RootFS` (struct)
- `Docker.Engine.ImageManifestSummary` (struct)
- `Docker.Engine.ImageManifestSummary.AttestationData` (struct)
- `Docker.Engine.ImageManifestSummary.ImageData` (struct)
- `Docker.Engine.ImageManifestSummary.ImageData.Size` (struct)
- `Docker.Engine.ImageManifestSummary.Kind` (enum)
- `Docker.Engine.ImageManifestSummary.Size` (struct)
- `Docker.Engine.ImageSummary` (struct)
- `Docker.Engine.ImagesDiskUsage` (struct)
- `Docker.Engine.IndexInfo` (struct)
- `Docker.Engine.JoinTokens` (struct)
- `Docker.Engine.Limit` (struct)
- `Docker.Engine.ManagerStatus` (struct)
- `Docker.Engine.ManagerStatus.Reachability` (enum)
- `Docker.Engine.Mount` (struct)
- `Docker.Engine.Mount.BindOptions` (struct)
- `Docker.Engine.Mount.BindOptions.Propagation` (enum)
- `Docker.Engine.Mount.ImageOptions` (struct)
- `Docker.Engine.Mount.TmpfsOptions` (struct)
- `Docker.Engine.Mount.VolumeOptions` (struct)
- `Docker.Engine.Mount.VolumeOptions.DriverConfig` (struct)
- `Docker.Engine.MountPoint` (struct)
- `Docker.Engine.NRIInfo` (struct)
- `Docker.Engine.Network` (struct)
- `Docker.Engine.NetworkAttachment` (struct)
- `Docker.Engine.NetworkAttachmentConfig` (struct)
- `Docker.Engine.NetworkCreateResponse` (struct)
- `Docker.Engine.NetworkInspect` (struct)
- `Docker.Engine.NetworkSettings` (struct)
- `Docker.Engine.NetworkStatus` (struct)
- `Docker.Engine.NetworkSummary` (struct)
- `Docker.Engine.NetworkingConfig` (struct)
- `Docker.Engine.Node` (struct)
- `Docker.Engine.NodeDescription` (struct)
- `Docker.Engine.NodeSpec` (struct)
- `Docker.Engine.NodeSpec.Availability` (enum)
- `Docker.Engine.NodeSpec.Role` (enum)
- `Docker.Engine.NodeStatus` (struct)
- `Docker.Engine.NodeStatus.State` (enum)
- `Docker.Engine.OCIDescriptor` (struct)
- `Docker.Engine.OCIPlatform` (struct)
- `Docker.Engine.ObjectVersion` (struct)
- `Docker.Engine.PeerInfo` (struct)
- `Docker.Engine.PeerNode` (struct)
- `Docker.Engine.Platform` (struct)
- `Docker.Engine.Plugin` (struct)
- `Docker.Engine.Plugin.Config` (struct)
- `Docker.Engine.Plugin.Config.Args` (struct)
- `Docker.Engine.Plugin.Config.Interface` (struct)
- `Docker.Engine.Plugin.Config.Linux` (struct)
- `Docker.Engine.Plugin.Config.Network` (struct)
- `Docker.Engine.Plugin.Config.Rootfs` (struct)
- `Docker.Engine.Plugin.Config.User` (struct)
- `Docker.Engine.Plugin.Settings` (struct)
- `Docker.Engine.PluginDevice` (struct)
- `Docker.Engine.PluginEnv` (struct)
- `Docker.Engine.PluginMount` (struct)
- `Docker.Engine.PluginPrivilege` (struct)
- `Docker.Engine.PluginsInfo` (struct)
- `Docker.Engine.PortBinding` (struct)
- `Docker.Engine.PortStatus` (struct)
- `Docker.Engine.PortSummary` (struct)
- `Docker.Engine.PortSummary.TypeValue` (enum)
- `Docker.Engine.ProcessConfig` (struct)
- `Docker.Engine.PullIdentity` (struct)
- `Docker.Engine.RegistryServiceConfig` (struct)
- `Docker.Engine.ResourceObject` (struct)
- `Docker.Engine.ResourceObject.GenericResources` (struct)
- `Docker.Engine.ResourceObject.GenericResources.DiscreteResourceSpec` (struct)
- `Docker.Engine.ResourceObject.GenericResources.NamedResourceSpec` (struct)
- `Docker.Engine.RestartPolicy` (struct)
- `Docker.Engine.RestartPolicy.Name` (enum)
- `Docker.Engine.RootFSStorage` (struct)
- `Docker.Engine.RootFSStorageSnapshot` (struct)
- `Docker.Engine.Runtime` (struct)
- `Docker.Engine.Secret` (struct)
- `Docker.Engine.SecretSpec` (struct)
- `Docker.Engine.Service` (struct)
- `Docker.Engine.Service.Endpoint` (struct)
- `Docker.Engine.Service.Endpoint.VirtualIPs` (struct)
- `Docker.Engine.Service.JobStatus` (struct)
- `Docker.Engine.Service.ServiceStatus` (struct)
- `Docker.Engine.Service.UpdateStatus` (struct)
- `Docker.Engine.Service.UpdateStatus.State` (enum)
- `Docker.Engine.ServiceCreateResponse` (struct)
- `Docker.Engine.ServiceSpec` (struct)
- `Docker.Engine.ServiceSpec.Mode` (struct)
- `Docker.Engine.ServiceSpec.Mode.Replicated` (struct)
- `Docker.Engine.ServiceSpec.Mode.ReplicatedJob` (struct)
- `Docker.Engine.ServiceSpec.RollbackConfig` (struct)
- `Docker.Engine.ServiceSpec.RollbackConfig.FailureAction` (enum)
- `Docker.Engine.ServiceSpec.RollbackConfig.Order` (enum)
- `Docker.Engine.ServiceSpec.UpdateConfig` (struct)
- `Docker.Engine.ServiceSpec.UpdateConfig.FailureAction` (enum)
- `Docker.Engine.ServiceSpec.UpdateConfig.Order` (enum)
- `Docker.Engine.ServiceUpdateResponse` (struct)
- `Docker.Engine.SignatureIdentity` (struct)
- `Docker.Engine.SignatureIdentity.SignatureType` (enum)
- `Docker.Engine.SignatureTimestamp` (struct)
- `Docker.Engine.SignatureTimestamp.TypeValue` (enum)
- `Docker.Engine.SignerIdentity` (struct)
- `Docker.Engine.Storage` (struct)
- `Docker.Engine.SubnetStatus` (struct)
- `Docker.Engine.Swarm` (struct)
- `Docker.Engine.SwarmInfo` (struct)
- `Docker.Engine.SwarmInfo.LocalNodeState` (enum)
- `Docker.Engine.SwarmSpec` (struct)
- `Docker.Engine.SwarmSpec.CAConfig` (struct)
- `Docker.Engine.SwarmSpec.CAConfig.ExternalCAs` (struct)
- `Docker.Engine.SwarmSpec.CAConfig.ExternalCAs.ProtocolValue` (enum)
- `Docker.Engine.SwarmSpec.Dispatcher` (struct)
- `Docker.Engine.SwarmSpec.EncryptionConfig` (struct)
- `Docker.Engine.SwarmSpec.Orchestration` (struct)
- `Docker.Engine.SwarmSpec.Raft` (struct)
- `Docker.Engine.SwarmSpec.TaskDefaults` (struct)
- `Docker.Engine.SwarmSpec.TaskDefaults.LogDriver` (struct)
- `Docker.Engine.SystemInfo` (struct)
- `Docker.Engine.SystemInfo.CgroupDriver` (enum)
- `Docker.Engine.SystemInfo.CgroupVersion` (enum)
- `Docker.Engine.SystemInfo.DefaultAddressPools` (struct)
- `Docker.Engine.SystemInfo.GenericResources` (struct)
- `Docker.Engine.SystemInfo.GenericResources.DiscreteResourceSpec` (struct)
- `Docker.Engine.SystemInfo.GenericResources.NamedResourceSpec` (struct)
- `Docker.Engine.SystemInfo.Isolation` (enum)
- `Docker.Engine.SystemVersion` (struct)
- `Docker.Engine.SystemVersion.Components` (struct)
- `Docker.Engine.SystemVersion.Platform` (struct)
- `Docker.Engine.TLSInfo` (struct)
- `Docker.Engine.Task` (struct)
- `Docker.Engine.Task.AssignedGenericResources` (struct)
- `Docker.Engine.Task.AssignedGenericResources.DiscreteResourceSpec` (struct)
- `Docker.Engine.Task.AssignedGenericResources.NamedResourceSpec` (struct)
- `Docker.Engine.Task.DesiredState` (enum)
- `Docker.Engine.TaskSpec` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Configs` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Configs.File` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.DNSConfig` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Isolation` (enum)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.AppArmor.Mode` (enum)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.CredentialSpec` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.Seccomp.Mode` (enum)
- `Docker.Engine.TaskSpec.ContainerSpec.Privileges.SelinuxContext` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Secrets` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Secrets.File` (struct)
- `Docker.Engine.TaskSpec.ContainerSpec.Ulimits` (struct)
- `Docker.Engine.TaskSpec.LogDriver` (struct)
- `Docker.Engine.TaskSpec.NetworkAttachmentSpec` (struct)
- `Docker.Engine.TaskSpec.Placement` (struct)
- `Docker.Engine.TaskSpec.Placement.Preferences` (struct)
- `Docker.Engine.TaskSpec.Placement.Preferences.Spread` (struct)
- `Docker.Engine.TaskSpec.PluginSpec` (struct)
- `Docker.Engine.TaskSpec.Resources` (struct)
- `Docker.Engine.TaskSpec.RestartPolicy` (struct)
- `Docker.Engine.TaskSpec.RestartPolicy.Condition` (enum)
- `Docker.Engine.TaskStatus` (struct)
- `Docker.Engine.TaskStatus.State` (enum)
- `Docker.Engine.ThrottleDevice` (struct)
- `Docker.Engine.Topology` (struct)
- `Docker.Engine.Volume` (struct)
- `Docker.Engine.Volume.Scope` (enum)
- `Docker.Engine.Volume.UsageData` (struct)
- `Docker.Engine.VolumeListResponse` (struct)
- `Docker.Engine.VolumesDiskUsage` (struct)

## Operations

### `Docker.API`

- `network(_:)`
- `start(_:)`
- `execute(_:in:)`
- `run(_:_:in:platform:environment:reaching:)`
- `address(of:port:)`
- `running(_:)`
- `log(of:lines:)`
- `remove(_:network:)`
- `images(of:label:)`
- `build(_:platform:contexts:labels:in:)`
- `push(_:)`
- `digests(of:)`
- `tag(_:as:)`
- `untag(_:)`

### `DockerEngineContracts.API.Auth`

- `create(_:)`: `POST /v1.56/auth`

### `DockerEngineContracts.API.Build`

- `create(_:_:_:)`: `POST /v1.56/build`

### `DockerEngineContracts.API.Build.Prune`

- `create(_:)`: `POST /v1.56/build/prune`

### `DockerEngineContracts.API.Commit`

- `create(_:_:)`: `POST /v1.56/commit`

### `DockerEngineContracts.API.Configs`

- `list(_:)`: `GET /v1.56/configs`
- `get(id:)`: `GET /v1.56/configs/{id}`
- `delete(id:)`: `DELETE /v1.56/configs/{id}`
- `update(id:_:_:)`: `POST /v1.56/configs/{id}/update`

### `DockerEngineContracts.API.Configs.Create`

- `create(_:)`: `POST /v1.56/configs/create`

### `DockerEngineContracts.API.Containers`

- `resize(id:_:)`: `POST /v1.56/containers/{id}/resize`
- `start(id:_:)`: `POST /v1.56/containers/{id}/start`
- `stop(id:_:)`: `POST /v1.56/containers/{id}/stop`
- `restart(id:_:)`: `POST /v1.56/containers/{id}/restart`
- `kill(id:_:)`: `POST /v1.56/containers/{id}/kill`
- `update(id:_:)`: `POST /v1.56/containers/{id}/update`
- `rename(id:_:)`: `POST /v1.56/containers/{id}/rename`
- `pause(id:)`: `POST /v1.56/containers/{id}/pause`
- `unpause(id:)`: `POST /v1.56/containers/{id}/unpause`
- `wait(id:_:)`: `POST /v1.56/containers/{id}/wait`
- `delete(id:_:)`: `DELETE /v1.56/containers/{id}`
- `exec(id:_:)`: `POST /v1.56/containers/{id}/exec`

### `DockerEngineContracts.API.Containers.Archive`

- `get(id:_:)`: `GET /v1.56/containers/{id}/archive`
- `replace(id:_:_:)`: `PUT /v1.56/containers/{id}/archive`
- `head(id:_:)`: `HEAD /v1.56/containers/{id}/archive`

### `DockerEngineContracts.API.Containers.Attach`

- `callAsFunction(id:_:)`: `POST /v1.56/containers/{id}/attach`

### `DockerEngineContracts.API.Containers.Attach.Ws`

- `get(id:_:)`: `GET /v1.56/containers/{id}/attach/ws`

### `DockerEngineContracts.API.Containers.Changes`

- `list(id:)`: `GET /v1.56/containers/{id}/changes`

### `DockerEngineContracts.API.Containers.Create`

- `create(_:_:)`: `POST /v1.56/containers/create`

### `DockerEngineContracts.API.Containers.Export`

- `get(id:)`: `GET /v1.56/containers/{id}/export`

### `DockerEngineContracts.API.Containers.Json`

- `list(_:)`: `GET /v1.56/containers/json`
- `get(id:_:)`: `GET /v1.56/containers/{id}/json`

### `DockerEngineContracts.API.Containers.Logs`

- `get(id:_:)`: `GET /v1.56/containers/{id}/logs`

### `DockerEngineContracts.API.Containers.Prune`

- `create(_:)`: `POST /v1.56/containers/prune`

### `DockerEngineContracts.API.Containers.Stats`

- `get(id:_:)`: `GET /v1.56/containers/{id}/stats`

### `DockerEngineContracts.API.Containers.Top`

- `get(id:_:)`: `GET /v1.56/containers/{id}/top`

### `DockerEngineContracts.API.Distribution.Json`

- `get(name:)`: `GET /v1.56/distribution/{name}/json`

### `DockerEngineContracts.API.Events`

- `getStream(_:)`: `GET /v1.56/events`
- `get(_:)`: `GET /v1.56/events`

### `DockerEngineContracts.API.Exec`

- `start(id:_:)`: `POST /v1.56/exec/{id}/start`
- `resize(id:_:)`: `POST /v1.56/exec/{id}/resize`

### `DockerEngineContracts.API.Exec.Json`

- `get(id:)`: `GET /v1.56/exec/{id}/json`

### `DockerEngineContracts.API.Images`

- `push(name:_:_:)`: `POST /v1.56/images/{name}/push`
- `tag(name:_:)`: `POST /v1.56/images/{name}/tag`
- `delete(name:_:)`: `DELETE /v1.56/images/{name}`

### `DockerEngineContracts.API.Images.Attestations`

- `list(name:_:)`: `GET /v1.56/images/{name}/attestations`

### `DockerEngineContracts.API.Images.Create`

- `create(_:_:_:)`: `POST /v1.56/images/create`

### `DockerEngineContracts.API.Images.Get`

- `get(name:_:)`: `GET /v1.56/images/{name}/get`
- `get(_:)`: `GET /v1.56/images/get`

### `DockerEngineContracts.API.Images.History`

- `list(name:_:)`: `GET /v1.56/images/{name}/history`

### `DockerEngineContracts.API.Images.Json`

- `list(_:)`: `GET /v1.56/images/json`
- `get(name:_:)`: `GET /v1.56/images/{name}/json`

### `DockerEngineContracts.API.Images.Load`

- `create(_:_:)`: `POST /v1.56/images/load`

### `DockerEngineContracts.API.Images.Prune`

- `create(_:)`: `POST /v1.56/images/prune`

### `DockerEngineContracts.API.Images.Search`

- `list(_:)`: `GET /v1.56/images/search`

### `DockerEngineContracts.API.Info`

- `get()`: `GET /v1.56/info`

### `DockerEngineContracts.API.Networks`

- `list(_:)`: `GET /v1.56/networks`
- `get(id:_:)`: `GET /v1.56/networks/{id}`
- `delete(id:)`: `DELETE /v1.56/networks/{id}`
- `connect(id:_:)`: `POST /v1.56/networks/{id}/connect`
- `disconnect(id:_:)`: `POST /v1.56/networks/{id}/disconnect`

### `DockerEngineContracts.API.Networks.Create`

- `create(_:)`: `POST /v1.56/networks/create`

### `DockerEngineContracts.API.Networks.Prune`

- `create(_:)`: `POST /v1.56/networks/prune`

### `DockerEngineContracts.API.Nodes`

- `list(_:)`: `GET /v1.56/nodes`
- `get(id:)`: `GET /v1.56/nodes/{id}`
- `delete(id:_:)`: `DELETE /v1.56/nodes/{id}`
- `update(id:_:_:)`: `POST /v1.56/nodes/{id}/update`

### `DockerEngineContracts.API.Ping`

- `get()`: `GET /v1.56/_ping`
- `head()`: `HEAD /v1.56/_ping`

### `DockerEngineContracts.API.Plugins`

- `list(_:)`: `GET /v1.56/plugins`
- `delete(name:_:)`: `DELETE /v1.56/plugins/{name}`
- `enable(name:_:)`: `POST /v1.56/plugins/{name}/enable`
- `disable(name:_:)`: `POST /v1.56/plugins/{name}/disable`
- `upgrade(name:_:_:_:)`: `POST /v1.56/plugins/{name}/upgrade`
- `push(name:)`: `POST /v1.56/plugins/{name}/push`
- `set(name:_:)`: `POST /v1.56/plugins/{name}/set`

### `DockerEngineContracts.API.Plugins.Create`

- `create(_:_:)`: `POST /v1.56/plugins/create`

### `DockerEngineContracts.API.Plugins.Json`

- `get(name:)`: `GET /v1.56/plugins/{name}/json`

### `DockerEngineContracts.API.Plugins.Privileges`

- `list(_:)`: `GET /v1.56/plugins/privileges`

### `DockerEngineContracts.API.Plugins.Pull`

- `create(_:_:_:)`: `POST /v1.56/plugins/pull`

### `DockerEngineContracts.API.Secrets`

- `list(_:)`: `GET /v1.56/secrets`
- `get(id:)`: `GET /v1.56/secrets/{id}`
- `delete(id:)`: `DELETE /v1.56/secrets/{id}`
- `update(id:_:_:)`: `POST /v1.56/secrets/{id}/update`

### `DockerEngineContracts.API.Secrets.Create`

- `create(_:)`: `POST /v1.56/secrets/create`

### `DockerEngineContracts.API.Services`

- `list(_:)`: `GET /v1.56/services`
- `get(id:_:)`: `GET /v1.56/services/{id}`
- `delete(id:)`: `DELETE /v1.56/services/{id}`
- `update(id:_:_:_:)`: `POST /v1.56/services/{id}/update`

### `DockerEngineContracts.API.Services.Create`

- `create(_:_:)`: `POST /v1.56/services/create`

### `DockerEngineContracts.API.Services.Logs`

- `get(id:_:)`: `GET /v1.56/services/{id}/logs`

### `DockerEngineContracts.API.Session`

- `create()`: `POST /v1.56/session`

### `DockerEngineContracts.API.Swarm`

- `get()`: `GET /v1.56/swarm`

### `DockerEngineContracts.API.Swarm.Init`

- `create(_:)`: `POST /v1.56/swarm/init`

### `DockerEngineContracts.API.Swarm.Join`

- `create(_:)`: `POST /v1.56/swarm/join`

### `DockerEngineContracts.API.Swarm.Leave`

- `create(_:)`: `POST /v1.56/swarm/leave`

### `DockerEngineContracts.API.Swarm.Unlock`

- `create(_:)`: `POST /v1.56/swarm/unlock`

### `DockerEngineContracts.API.Swarm.Unlockkey`

- `get()`: `GET /v1.56/swarm/unlockkey`

### `DockerEngineContracts.API.Swarm.Update`

- `create(_:_:)`: `POST /v1.56/swarm/update`

### `DockerEngineContracts.API.System.Df`

- `get(_:)`: `GET /v1.56/system/df`

### `DockerEngineContracts.API.Tasks`

- `list(_:)`: `GET /v1.56/tasks`
- `get(id:)`: `GET /v1.56/tasks/{id}`

### `DockerEngineContracts.API.Tasks.Logs`

- `get(id:_:)`: `GET /v1.56/tasks/{id}/logs`

### `DockerEngineContracts.API.Version`

- `get()`: `GET /v1.56/version`

### `DockerEngineContracts.API.Volumes`

- `get(_:)`: `GET /v1.56/volumes`
- `get(name:)`: `GET /v1.56/volumes/{name}`
- `replace(name:_:_:)`: `PUT /v1.56/volumes/{name}`
- `delete(name:_:)`: `DELETE /v1.56/volumes/{name}`

### `DockerEngineContracts.API.Volumes.Create`

- `create(_:)`: `POST /v1.56/volumes/create`

### `DockerEngineContracts.API.Volumes.Prune`

- `create(_:)`: `POST /v1.56/volumes/prune`
