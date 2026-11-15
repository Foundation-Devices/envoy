// SPDX-FileCopyrightText: 2026 Foundation Devices Inc.
//
// SPDX-License-Identifier: GPL-3.0-or-later

import Flutter
import Foundation
import Security

/// Stores Prime shards in the shared, synchronizable Keychain access group.
final class ShardStore: NSObject {
    static let shared = ShardStore()

    private static let channelName = "envoy/shard_store"
    private static let shardFileName = "prime.secret"
    private static let legacyShardFileName = "prime.secrets"
    private static let legacyKVSKey = "prime"
    private static let keychainService = "com.foundationdevices.prime-shards.v1"
    private static let accountPrefix = "shard"
    private static let sharedAccessGroupSuffix = "com.foundationdevices.shared"
    private static let accessGroupProbeService = "com.foundationdevices.envoy.shard-store-probe"
    private static let appGroupID = "group.com.foundationdevices.envoy"
    private static let legacyBackupDirectoryName = "ShardMigrationRollback-v1"

    private let ubiquitousStore = NSUbiquitousKeyValueStore.default
    private var channel: FlutterMethodChannel?
    private var started = false
    private var resolvedPrivateAccessGroup: String?

    private override init() {
        super.init()
    }

    func start() {
        guard !started else { return }
        started = true

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(ubiquitousKeyValueStoreDidChange(_:)),
            name: NSUbiquitousKeyValueStore.didChangeExternallyNotification,
            object: ubiquitousStore
        )
        if !ubiquitousStore.synchronize() {
            log("legacy storage is unavailable")
        }
        restoreLegacyDataFromKVS()
    }

    func register(binaryMessenger: FlutterBinaryMessenger) {
        let channel = FlutterMethodChannel(
            name: Self.channelName,
            binaryMessenger: binaryMessenger
        )
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        self.channel = channel
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        do {
            switch call.method {
            case "write_prime_shard":
                let arguments = try shardArguments(call.arguments, requireShard: true)
                guard let timestamp = arguments.timestamp,
                      let shard = arguments.shard else {
                    throw ShardStoreError.invalidArguments
                }
                try writeShard(
                    fingerprint: arguments.fingerprint,
                    timestamp: timestamp,
                    shard: shard
                )
                result(true)
            case "read_prime_shard":
                let arguments = try shardArguments(call.arguments, requireShard: false)
                let shard = try readShard(
                    fingerprint: arguments.fingerprint,
                    timestamp: arguments.timestamp
                )
                if let shard {
                    result(FlutterStandardTypedData(bytes: shard))
                } else {
                    result(nil)
                }
            case "read_legacy_prime_shard_files":
                readLegacyShardSnapshots(result: result)
            case "finalize_legacy_prime_shard_file":
                finalizeLegacyShardSnapshot(call.arguments, result: result)
#if DEBUG
            case "debug_clear_shard_store":
                result(try clearStore())
#endif
            default:
                result(FlutterMethodNotImplemented)
            }
        } catch {
            result(
                FlutterError(
                    code: "SHARD_STORE_ERROR",
                    message: String(describing: error),
                    details: nil
                )
            )
        }
    }

    private func shardArguments(
        _ rawArguments: Any?,
        requireShard: Bool
    ) throws -> (fingerprint: Data, timestamp: UInt32?, shard: Data?) {
        guard let arguments = rawArguments as? [String: Any],
              let fingerprint = flutterData(arguments["fingerprint"]),
              fingerprint.count == 32 else {
            throw ShardStoreError.invalidArguments
        }

        var timestamp: UInt32?
        if let rawTimestamp = arguments["timestamp"], !(rawTimestamp is NSNull) {
            guard let number = rawTimestamp as? NSNumber,
                  number.int64Value >= 0,
                  number.uint64Value <= UInt64(UInt32.max) else {
                throw ShardStoreError.invalidArguments
            }
            timestamp = UInt32(number.uint64Value)
        }

        let shard = flutterData(arguments["shard"])
        if requireShard && (timestamp == nil || shard?.isEmpty != false) {
            throw ShardStoreError.invalidArguments
        }
        return (fingerprint, timestamp, shard)
    }

    private func flutterData(_ value: Any?) -> Data? {
        if let typedData = value as? FlutterStandardTypedData {
            return typedData.data
        }
        return value as? Data
    }

    private func writeShard(
        fingerprint: Data,
        timestamp: UInt32,
        shard: Data
    ) throws {
        let account = shardAccount(fingerprint: fingerprint, timestamp: timestamp)
        let record = ShardRecord(
            version: 1,
            fingerprint: fingerprint,
            timestamp: timestamp,
            shard: shard
        )
        let encoder = PropertyListEncoder()
        encoder.outputFormat = .binary
        let encoded = try encoder.encode(record)
        let accessGroup = try sharedAccessGroup

        if let existingData = try readKeychainData(
            accessGroup: accessGroup,
            account: account
        ) {
            guard try decodeShardRecord(existingData) == record else {
                throw ShardStoreError.conflict
            }
            return
        }

        let item: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: account,
            kSecAttrService: Self.keychainService,
            kSecAttrAccessGroup: accessGroup,
            kSecAttrSynchronizable: true,
            kSecAttrAccessible: kSecAttrAccessibleAfterFirstUnlock,
            kSecValueData: encoded
        ]
        let status = SecItemAdd(item as CFDictionary, nil)
        if status == errSecDuplicateItem {
            guard let existingData = try readKeychainData(
                accessGroup: accessGroup,
                account: account
            ), try decodeShardRecord(existingData) == record else {
                throw ShardStoreError.conflict
            }
        } else if status != errSecSuccess {
            throw ShardStoreError.keychain(status)
        }

        guard let readback = try readKeychainData(
            accessGroup: accessGroup,
            account: account
        ), try decodeShardRecord(readback) == record else {
            throw ShardStoreError.readbackFailed
        }
    }

    private func readShard(
        fingerprint: Data,
        timestamp: UInt32?
    ) throws -> Data? {
        let resolvedTimestamp: UInt32
        if let timestamp {
            resolvedTimestamp = timestamp
        } else {
            guard let latest = try latestShardTimestamp(fingerprint: fingerprint) else {
                return nil
            }
            resolvedTimestamp = latest
        }

        let account = shardAccount(
            fingerprint: fingerprint,
            timestamp: resolvedTimestamp
        )
        guard let data = try readKeychainData(
            accessGroup: sharedAccessGroup,
            account: account
        ) else {
            return nil
        }
        let record = try decodeShardRecord(data)
        guard record.fingerprint == fingerprint,
              record.timestamp == resolvedTimestamp else {
            throw ShardStoreError.invalidRecord
        }
        return record.shard
    }

    private func latestShardTimestamp(fingerprint: Data) throws -> UInt32? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: Self.keychainService,
            kSecAttrAccessGroup: try sharedAccessGroup,
            kSecAttrSynchronizable: true,
            kSecReturnAttributes: true,
            kSecMatchLimit: kSecMatchLimitAll
        ]
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        if status == errSecItemNotFound {
            return nil
        }
        guard status == errSecSuccess else {
            throw ShardStoreError.keychain(status)
        }

        let attributes: [[String: Any]]
        if let allAttributes = result as? [[String: Any]] {
            attributes = allAttributes
        } else if let singleAttributes = result as? [String: Any] {
            attributes = [singleAttributes]
        } else {
            throw ShardStoreError.invalidRecord
        }

        let fingerprintHex = fingerprint.map { String(format: "%02x", $0) }.joined()
        return attributes.compactMap { item in
            guard let account = item[kSecAttrAccount as String] as? String else {
                return nil
            }
            return shardTimestamp(account: account, fingerprintHex: fingerprintHex)
        }.max()
    }

    private func shardAccount(fingerprint: Data, timestamp: UInt32) -> String {
        let fingerprintHex = fingerprint.map { String(format: "%02x", $0) }.joined()
        return "\(Self.accountPrefix):\(fingerprintHex):\(timestamp)"
    }

    private func shardTimestamp(account: String, fingerprintHex: String) -> UInt32? {
        let parts = account.split(separator: ":", omittingEmptySubsequences: false)
        guard parts.count == 3,
              parts[0] == Substring(Self.accountPrefix),
              parts[1] == Substring(fingerprintHex) else {
            return nil
        }
        return UInt32(parts[2])
    }

    private func decodeShardRecord(_ data: Data) throws -> ShardRecord {
        let record: ShardRecord
        do {
            record = try PropertyListDecoder().decode(ShardRecord.self, from: data)
        } catch {
            throw ShardStoreError.invalidRecord
        }
        guard record.version == 1,
              record.fingerprint.count == 32,
              !record.shard.isEmpty else {
            throw ShardStoreError.invalidRecord
        }
        return record
    }

    private func readKeychainData(
        accessGroup: String,
        account: String
    ) throws -> Data? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: account,
            kSecAttrService: Self.keychainService,
            kSecAttrAccessGroup: accessGroup,
            kSecAttrSynchronizable: true,
            kSecMatchLimit: kSecMatchLimitOne,
            kSecReturnData: true
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        switch status {
        case errSecSuccess:
            guard let data = item as? Data else {
                throw ShardStoreError.invalidRecord
            }
            return data
        case errSecItemNotFound:
            return nil
        default:
            throw ShardStoreError.keychain(status)
        }
    }

#if DEBUG
    private func clearStore() throws -> Int {
        let itemCount = try storeItemCount()
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: Self.keychainService,
            kSecAttrAccessGroup: try sharedAccessGroup,
            kSecAttrSynchronizable: kSecAttrSynchronizableAny
        ]
        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw ShardStoreError.keychain(status)
        }
        guard try storeItemCount() == 0 else {
            throw ShardStoreError.readbackFailed
        }
        log("cleared \(itemCount) shard Keychain item(s)")
        return itemCount
    }

    private func storeItemCount() throws -> Int {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrService: Self.keychainService,
            kSecAttrAccessGroup: try sharedAccessGroup,
            kSecAttrSynchronizable: kSecAttrSynchronizableAny,
            kSecReturnAttributes: true,
            kSecMatchLimit: kSecMatchLimitAll
        ]
        var result: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        if status == errSecItemNotFound {
            return 0
        }
        guard status == errSecSuccess else {
            throw ShardStoreError.keychain(status)
        }

        if let allAttributes = result as? [[String: Any]] {
            return allAttributes.count
        }
        if result is [String: Any] {
            return 1
        }
        throw ShardStoreError.invalidRecord
    }
#endif

    private func readLegacyShardSnapshots(result: @escaping FlutterResult) {
        DispatchQueue.global(qos: .userInitiated).async {
            do {
                var seenPaths = Set<String>()
                var snapshots: [[String: Any]] = []
                for (identifier, url) in try self.legacyShardLocations() {
                    let path = url.standardizedFileURL.path
                    guard seenPaths.insert(path).inserted,
                          FileManager.default.fileExists(atPath: path) else {
                        continue
                    }
                    let data = try Data(contentsOf: url)
                    snapshots.append([
                        "identifier": identifier,
                        "data": FlutterStandardTypedData(bytes: data)
                    ])
                }
                DispatchQueue.main.async {
                    result(snapshots)
                }
            } catch {
                DispatchQueue.main.async {
                    result(
                        FlutterError(
                            code: "SHARD_MIGRATION_ERROR",
                            message: String(describing: error),
                            details: nil
                        )
                    )
                }
            }
        }
    }

    private func finalizeLegacyShardSnapshot(
        _ rawArguments: Any?,
        result: @escaping FlutterResult
    ) {
        guard let arguments = rawArguments as? [String: Any],
              let identifier = arguments["identifier"] as? String,
              let expectedData = flutterData(arguments["data"]) else {
            result(
                FlutterError(
                    code: "SHARD_MIGRATION_ERROR",
                    message: ShardStoreError.invalidArguments.localizedDescription,
                    details: nil
                )
            )
            return
        }

        DispatchQueue.global(qos: .userInitiated).async {
            do {
                guard let sourceURL = try self.legacyShardLocations()
                    .first(where: { $0.0 == identifier })?.1 else {
                    throw ShardStoreError.invalidArguments
                }
                let backupURL = try self.legacyBackupURL(identifier: identifier)
                let fileManager = FileManager.default
                let backupMatchesExpectedData = {
                    (try? Data(contentsOf: backupURL)) == expectedData
                }

                if !fileManager.fileExists(atPath: sourceURL.path) {
                    guard backupMatchesExpectedData() else {
                        throw ShardStoreError.backupVerificationFailed
                    }
                    DispatchQueue.main.async { result(true) }
                    return
                }

                let currentData: Data
                do {
                    currentData = try Data(contentsOf: sourceURL)
                } catch {
                    guard !fileManager.fileExists(atPath: sourceURL.path),
                          backupMatchesExpectedData() else {
                        throw error
                    }
                    DispatchQueue.main.async { result(true) }
                    return
                }
                guard currentData == expectedData else {
                    throw ShardStoreError.legacySourceChanged
                }

                // shortcut: Keep one protected rollback copy; delete it in the next migration version.
                if !backupMatchesExpectedData() {
                    try currentData.write(to: backupURL, options: .atomic)
                }
                try fileManager.setAttributes(
                    [.protectionKey: FileProtectionType.completeUntilFirstUserAuthentication],
                    ofItemAtPath: backupURL.path
                )
                guard try Data(contentsOf: backupURL) == currentData else {
                    throw ShardStoreError.backupVerificationFailed
                }

                if identifier == "application-support-v1" {
                    self.ubiquitousStore.removeObject(forKey: Self.legacyKVSKey)
                    self.ubiquitousStore.synchronize()
                }

                do {
                    try fileManager.removeItem(at: sourceURL)
                } catch {
                    guard !fileManager.fileExists(atPath: sourceURL.path) else {
                        throw error
                    }
                }
                self.log("backed up and removed legacy shard source \(identifier)")
                DispatchQueue.main.async { result(true) }
            } catch {
                DispatchQueue.main.async {
                    result(
                        FlutterError(
                            code: "SHARD_MIGRATION_ERROR",
                            message: String(describing: error),
                            details: nil
                        )
                    )
                }
            }
        }
    }

    private func legacyShardLocations() throws -> [(String, URL)] {
        var locations: [(String, URL)] = []
        if let ubiquityURL = FileManager.default.url(
            forUbiquityContainerIdentifier: "iCloud.com.foundationdevices.envoy"
        ) {
            locations.append((
                "icloud-documents",
                ubiquityURL
                    .appendingPathComponent("Documents")
                    .appendingPathComponent(Self.shardFileName)
            ))
        }
        if let container = FileManager.default.containerURL(
            forSecurityApplicationGroupIdentifier: Self.appGroupID
        ) {
            locations.append((
                "app-group",
                container.appendingPathComponent(Self.shardFileName)
            ))
        }

        let applicationSupport = try applicationSupportURL()
        locations.append((
            "application-support",
            applicationSupport.appendingPathComponent(Self.shardFileName)
        ))
        locations.append((
            "application-support-v1",
            applicationSupport.appendingPathComponent(Self.legacyShardFileName)
        ))
        return locations
    }

    private func applicationSupportURL() throws -> URL {
        try FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        )
    }

    private func legacyBackupURL(identifier: String) throws -> URL {
        var directoryURL = try applicationSupportURL().appendingPathComponent(
            Self.legacyBackupDirectoryName,
            isDirectory: true
        )
        try FileManager.default.createDirectory(
            at: directoryURL,
            withIntermediateDirectories: true
        )
        var resourceValues = URLResourceValues()
        resourceValues.isExcludedFromBackup = true
        try directoryURL.setResourceValues(resourceValues)
        return directoryURL
            .appendingPathComponent(identifier)
            .appendingPathExtension("bak")
    }

    private func restoreLegacyDataFromKVS() {
        guard let data = ubiquitousStore.string(forKey: Self.legacyKVSKey) else {
            return
        }
        do {
            let url = try applicationSupportURL().appendingPathComponent(
                Self.legacyShardFileName
            )
            try data.write(to: url, atomically: true, encoding: .utf8)
        } catch {
            log("legacy data restore failed")
        }
    }

    private var sharedAccessGroup: String {
        get throws {
            let privateGroup = try privateAccessGroup
            guard let bundleID = Bundle.main.bundleIdentifier,
                  privateGroup.hasSuffix(bundleID) else {
                throw ShardStoreError.unableToResolveAccessGroup
            }
            let prefix = privateGroup.dropLast(bundleID.count)
            return prefix + Self.sharedAccessGroupSuffix
        }
    }

    private var privateAccessGroup: String {
        get throws {
            if let resolvedPrivateAccessGroup {
                return resolvedPrivateAccessGroup
            }

            let account = UUID().uuidString
            let lookup: [CFString: Any] = [
                kSecClass: kSecClassGenericPassword,
                kSecAttrAccount: account,
                kSecAttrService: Self.accessGroupProbeService
            ]
            var item = lookup
            item[kSecValueData] = Data()
            item[kSecAttrAccessible] = kSecAttrAccessibleAfterFirstUnlock
            let addStatus = SecItemAdd(item as CFDictionary, nil)
            defer {
                SecItemDelete(lookup as CFDictionary)
            }

            guard addStatus == errSecSuccess else {
                throw ShardStoreError.keychain(addStatus)
            }

            var query = lookup
            query[kSecReturnAttributes] = true
            query[kSecMatchLimit] = kSecMatchLimitOne
            var result: CFTypeRef?
            let readStatus = SecItemCopyMatching(query as CFDictionary, &result)
            guard readStatus == errSecSuccess,
                  let attributes = result as? [String: Any],
                  let accessGroup = attributes[kSecAttrAccessGroup as String] as? String else {
                throw ShardStoreError.unableToResolveAccessGroup
            }
            resolvedPrivateAccessGroup = accessGroup
            return accessGroup
        }
    }

    @objc
    private func ubiquitousKeyValueStoreDidChange(_ notification: Notification) {
        guard let userInfo = notification.userInfo,
              let reason = userInfo[NSUbiquitousKeyValueStoreChangeReasonKey] as? Int,
              let keys = userInfo[NSUbiquitousKeyValueStoreChangedKeysKey] as? [String] else {
            return
        }

        switch reason {
        case NSUbiquitousKeyValueStoreAccountChange,
             NSUbiquitousKeyValueStoreServerChange,
             NSUbiquitousKeyValueStoreInitialSyncChange:
            if keys.contains(Self.legacyKVSKey) {
                restoreLegacyDataFromKVS()
            }
        default:
            break
        }
    }

    private func log(_ message: String) {
        print("Shard Store: \(message)")
        NativeLogStream.shared.log(category: "Shard Store", message: "iOS: \(message)")
    }
}

private struct ShardRecord: Codable, Equatable {
    let version: UInt8
    let fingerprint: Data
    let timestamp: UInt32
    let shard: Data
}

private enum ShardStoreError: LocalizedError {
    case invalidArguments
    case invalidRecord
    case conflict
    case keychain(OSStatus)
    case readbackFailed
    case legacySourceChanged
    case backupVerificationFailed
    case unableToResolveAccessGroup

    var errorDescription: String? {
        switch self {
        case .invalidArguments:
            return "The shard arguments are invalid"
        case .invalidRecord:
            return "The stored shard record is invalid"
        case .conflict:
            return "A different shard already exists for this backup"
        case let .keychain(status):
            return "Keychain operation failed with status \(status)"
        case .readbackFailed:
            return "Shard readback failed"
        case .legacySourceChanged:
            return "The legacy shard source changed during migration"
        case .backupVerificationFailed:
            return "The legacy shard backup could not be verified"
        case .unableToResolveAccessGroup:
            return "Unable to resolve the signed Keychain access group"
        }
    }
}
