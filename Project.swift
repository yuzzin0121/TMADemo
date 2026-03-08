import ProjectDescription

let project = Project(
    name: "TMADemo",
    targets: [
        .target(
            name: "TMADemo",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.TMADemo",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "TMADemo/Sources",
                "TMADemo/Resources",
            ],
            dependencies: []
        ),
        .target(
            name: "TMADemoTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.TMADemoTests",
            infoPlist: .default,
            buildableFolders: [
                "TMADemo/Tests"
            ],
            dependencies: [.target(name: "TMADemo")]
        ),
    ]
)
