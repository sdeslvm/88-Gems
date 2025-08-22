import Foundation
import SwiftUI

struct GemsEntryScreen: View {
    @StateObject private var loader: GemsWebLoader

    init(loader: GemsWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            GemsWebViewBox(loader: loader)
                .opacity(loader.state == GemsWebStatus.finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                GemsProgressIndicator(value: percent)
            case .failure(let err):
                GemsErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                GemsOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct GemsProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            GemsLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct GemsErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct GemsOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
