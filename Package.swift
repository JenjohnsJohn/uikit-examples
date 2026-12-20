// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "UikitExamples", platforms: [.iOS(.v16),.macOS(.v13)],
    products: [.library(name: "UikitExamples",targets:["UikitExamples"])],
    targets: [.target(name:"UikitExamples"), .testTarget(name:"ExampleTests",dependencies:["UikitExamples"])])
