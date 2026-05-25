// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// GSN fork — see docs/native-calls-m4-forks.md in the gsnapp repo. The
// binaryTarget URL points at our own GitHub Release rather than
// element-hq's so consumers resolve to the fork that contains the
// `encryptAndSendRawToDevice`, `subscribeToDeviceEvents`, and
// `exportRoomKeys` FFI additions needed by native-calls M4. Bump the
// `-gsn<N>` suffix on `version` for every fork-cut release.
import PackageDescription
let checksum = "b50022fe31c25d92b5a171e53f4a6c30b6a57257b4e6d56f49937e956fefce87"
let version = "26.04.16-gsn1"
let url = "https://github.com/michaelgsn/matrix-rust-components-swift/releases/download/\(version)/MatrixSDKFFI.xcframework.zip"
let package = Package(
    name: "MatrixRustSDK",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(name: "MatrixRustSDK", type: .dynamic, targets: ["MatrixRustSDK"]),
    ],
    targets: [
        .binaryTarget(name: "MatrixSDKFFI", url: url, checksum: checksum),
        .target(name: "MatrixRustSDK", dependencies: [.target(name: "MatrixSDKFFI")])
    ]
)
