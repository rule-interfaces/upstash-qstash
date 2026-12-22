# upstash-qstash

The QStash API of Upstash as one typed interface: a call is a value, printed as a request and read back

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/upstash-qstash", branch: "main")`
- `.product(name: "Upstash QStash", package: "upstash-qstash")`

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
- `Upstash.QStash.Failure.Refusal` (struct)
- `Upstash.QStash.Failure.Refusal.Body` (typealias)
- `Upstash.QStash.Failure.Refusal.Buffer` (typealias)
- `Upstash.QStash.Failure.Refusal.Failure` (typealias)
- `Upstash.QStash.Failure.Refusal.Input` (typealias)
- `Upstash.QStash.Failure.Refusal.Output` (typealias)
- `Upstash.QStash.Header` (enum)
- `Upstash.QStash.Keys` (struct)
- `Upstash.QStash.Keys.Interface` (protocol)
- `Upstash.QStash.Message` (struct)
- `Upstash.QStash.Message.ID` (struct)
- `Upstash.QStash.Messages` (struct)
- `Upstash.QStash.Messages.Interface` (protocol)
- `Upstash.QStash.Moment` (struct)
- `Upstash.QStash.Published` (struct)
- `Upstash.QStash.Retries` (struct)
- `Upstash.QStash.Signature` (struct)
- `Upstash.QStash.Signature.Claims` (struct)
- `Upstash.QStash.Signature.Key` (struct)
- `Upstash.QStash.Signature.Keys` (struct)

## Operations

### `Upstash.QStash.Keys`

- `get()`: `GET /`

### `Upstash.QStash.Messages`

- `publish(destination:method:retries:delay:notBefore:type:forward:options:body:)`: `POST /`
- `get(id:)`: `GET /`
- `cancel(id:)`: `DELETE /`
