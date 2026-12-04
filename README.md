# msgpack-objc
An Objective-C wrapper for [msgpack-c](https://github.com/msgpack/msgpack-c). Focuses on ease of use and speed. 
If you need configurability, there are other, more advanced libraries, for example [MPMessagePack](https://github.com/gabriel/MPMessagePack).

This library will always try to use sane defaults. If any nil value is encountered in the MessagePack-data, the object will
be omitted instead of returning an `[NSNull null]`. This means that there can be no nil objects in dictionaries, and object-less
keys will be lost in translation. Arrays drop their nil elements the same way, so `[nil, 1]` unpacks to `@[@1]`. An invalid
UTF-8 string or an unregistered extension type unpacks to nil, and is omitted too.

### Example usage:
```objc
#import <MessagePack/MessagePack.h>

NSDictionary *dictionary = @{@"name": @"msgpack-objc"};

NSData *messagePackData = [MessagePack packObject:dictionary];
NSDictionary *unpackedDictionary = [MessagePack unpackData:messagePackData];
```

### Supported native types:
- `NSArray`
- `NSData`
- `NSDate` (using [MessagePack timestamps](https://github.com/msgpack/msgpack/blob/master/spec.md#timestamp-extension-type))
- `NSDictionary`
- `NSNumber` (`boolean`, `u64`, `i64`, `float32/64`)
- `NSString`

## Extension support

The library supports [MessagePack timestamps](https://github.com/msgpack/msgpack/blob/master/spec.md#timestamp-extension-type),
and will return an `NSDate`-object whenever one is encountered. When serializing, any `NSDate`-objects will also be
serialized as native MessagePack timestamps.

You can add native serialization for your own classes by conforming to protocol `MessagePackSerializable` and register it like this:
```c
[MessagePack registerClass:Person.class forExtensionType:14];
```

## Installation and development

The repo is a Swift package (`Package.swift`) and a CocoaPods pod (`MessagePack.podspec`), and both use the same `vX.Y.Z` tag.
Run the tests with `swift test`, or open `Package.swift` in Xcode.

The C part of [msgpack-c](https://github.com/msgpack/msgpack-c) `cpp-3.2.0` is copied into `msgpack-c/` (Boost license, see `msgpack-c/LICENSE_1_0.txt`).
The Swift package compiles it into the `MessagePack` target and keeps its headers private. The pod still depends on the `msgpack-c` pod instead.
