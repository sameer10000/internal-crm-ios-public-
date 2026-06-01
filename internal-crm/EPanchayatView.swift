import SwiftUI

struct EPanchayatView: View {
    @State private var step: WorkspaceStep = .start
    @State private var workspaceName = "My Workspace"

    var body: some View {
        switch step {
        case .start:
            WorkspaceStartView(
                onCreate: {
                    step = .create
                },
                onJoin: {
                    workspaceName = "Joined Workspace"
                    step = .join
                }
            )

        case .create:
            CreateWorkspaceView { name in
                workspaceName = name
                step = .dashboard
            }
        case .join:
            JoinWorkspaceView(
                  workspaceName: "Acme Global Design",
                   onJoin: {
                   workspaceName = "Acme Global Design"
                   step = .dashboard
                            },
                   onCancel: {
                  step = .start
                            }
                        )
        case .dashboard:
            EPanchayatDashboardView(workspaceName: workspaceName)
        }
    }
}

enum WorkspaceStep {
    case start
    case create
    case dashboard
    case join
}
