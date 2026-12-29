import Foundation
import Testing
@testable import FreefallClient

/// Which of several installed versions of one app `open` picks when one of
/// them is running. The running check is faked: no app is started.
@Suite struct ApplicationVersionTests {
    private func app(_ folder: String, in root: URL, id: String?, version: String) throws -> URL {
        let url = root.appendingPathComponent("\(folder)/Acme Paint.app")
        let contents = url.appendingPathComponent("Contents")
        try FileManager.default.createDirectory(at: contents, withIntermediateDirectories: true)
        var info = ["CFBundlePackageType": "APPL", "CFBundleShortVersionString": version]
        info["CFBundleIdentifier"] = id
        try PropertyListSerialization.data(fromPropertyList: info, format: .xml, options: 0)
            .write(to: contents.appendingPathComponent("Info.plist"))
        return url
    }

    @Test func theRunningVersionWinsElseTheNewest() throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: root) }
        let old = try app("2025", in: root, id: "example.paint", version: "9.11")
        let mid = try app("2026", in: root, id: "example.paint", version: "10.1")
        let new = try app("2027", in: root, id: "Example.Paint", version: "11.0")
        let all = [old, new, mid]
        #expect(ApplicationNames.version(of: all, isRunning: { _ in false }) == new)
        #expect(ApplicationNames.version(of: all, isRunning: { $0 == old }) == old)
        #expect(ApplicationNames.version(of: all, isRunning: { $0 != new }) == new, "two running: the newest")
        let other = try app("Other", in: root, id: "example.other", version: "12.0")
        #expect(ApplicationNames.version(of: [new, other], isRunning: { $0 == new }) == nil, "another app")
        let unnamed = try [app("X", in: root, id: nil, version: "1"), app("Y", in: root, id: nil, version: "2")]
        #expect(ApplicationNames.version(of: unnamed, isRunning: { _ in false }) == nil, "no identifier to compare")
    }
}
