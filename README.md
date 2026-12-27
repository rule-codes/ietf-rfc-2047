# ietf-rfc-2047

Use this package when you read a mail header that may contain encoded words such as =?ISO-8859-1?Q?Keld_J=F8rn_Simonsen?=.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-2047", branch: "main")`
- `.product(name: "IETF RFC 2047", package: "ietf-rfc-2047")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 2047` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_2047

- `IETF.RFC.2047` (enum)
- `IETF.RFC.2047.EncodedWord` (struct)
- `IETF.RFC.2047.EncodedWord.Error` (enum)
- `IETF.RFC.2047.Encoding` (enum)
- `IETF.RFC.2047.Text` (struct)
- `IETF.RFC.2047.Text.Segment` (enum)
