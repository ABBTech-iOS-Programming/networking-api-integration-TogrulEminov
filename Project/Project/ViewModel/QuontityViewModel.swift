import Observation
import SwiftUI

@Observable
final class QuontityViewModel {

    private(set) var count: Int
    private(set) var message: String
    private(set) var isError: Bool

    init(
        count: Int = 1,
        message: String = "",
        isError: Bool = false
    ) {
        self.count = count
        self.message = message
        self.isError = isError
    }

    func increment() {
        guard count <= 9 else {
            message = "Maksimum 10 məhsul əlavə edə bilərsən"
            isError = true
            return
        }

        count += 1
        clearError()
    }

    func decrement() {
        guard count > 1 else {
            message = "Miqdar 1-dən az ola bilməz"
            isError = true
            return
        }

        count -= 1
        clearError()
    }

    private func clearError() {
        isError = false
        message = ""
    }
}
