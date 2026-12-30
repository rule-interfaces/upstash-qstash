# upstash-qstash

An unofficial interface for the Upstash API. Not affiliated with or endorsed by Upstash.

The QStash API of Upstash as one typed interface: a call is a value, printed as a request and read back

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/upstash-qstash", branch: "main")`
- `.product(name: "Upstash QStash", package: "upstash-qstash")`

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

## Products

- `Upstash QStash` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Upstash_QStash

- `Upstash.QStash` (enum)
- `Upstash.QStash.API` (struct)
- `Upstash.QStash.API.Interface` (protocol)
- `Upstash.QStash.Cancelled` (struct)
- `Upstash.QStash.Content` (struct)
- `Upstash.QStash.Content.Body` (typealias)
- `Upstash.QStash.Content.Buffer` (typealias)
- `Upstash.QStash.Content.Failure` (typealias)
- `Upstash.QStash.Content.Input` (typealias)
- `Upstash.QStash.Content.Output` (typealias)
- `Upstash.QStash.Delay` (struct)
- `Upstash.QStash.Destination` (struct)
- `Upstash.QStash.Error` (struct)
- `Upstash.QStash.Failure` (enum)
- `Upstash.QStash.Header` (enum)
- `Upstash.QStash.Keys` (struct)
- `Upstash.QStash.Keys.Interface` (protocol)
- `Upstash.QStash.Message` (struct)
- `Upstash.QStash.Message.Coder` (struct)
- `Upstash.QStash.Message.ID` (struct)
- `Upstash.QStash.Messages` (struct)
- `Upstash.QStash.Messages.Interface` (protocol)
- `Upstash.QStash.Moment` (struct)
- `Upstash.QStash.Published` (struct)
- `Upstash.QStash.Signature` (struct)
- `Upstash.QStash.Signature.Key` (struct)
- `Upstash.QStash.Signature.Keys` (struct)

## Operations

### `Upstash.QStash.Keys`

- `get()`: `GET /v2/keys`

### `Upstash.QStash.Messages`

- `publish(destination:method:retries:delay:notBefore:type:forward:options:body:)`: `POST`, route not read
- `get(id:)`: `GET /v2/messages/{id}`
- `cancel(id:)`: `DELETE /v2/messages/{id}`
