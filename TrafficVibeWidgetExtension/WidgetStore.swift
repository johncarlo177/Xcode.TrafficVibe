import Foundation

struct WidgetStore {
    static func readSnapshot() -> WidgetSnapshotModel? {
        guard let defaults = UserDefaults(suiteName: AppConstants.appGroupID),
              let data = defaults.data(forKey: AppConstants.widgetSnapshotKey),
              let model = try? JSONDecoder().decode(WidgetSnapshotModel.self, from: data) else {
            return nil
        }
        return model
    }
}
