import DeviceCheck
import Flutter
import XCTest

@testable import device_identity_plugin

class DeviceIdentityPluginTests: XCTestCase {
    func testAppleErrorsMapToDartCodes() {
        let expected: [(Error, String)] = [
            (DCError(.featureUnsupported), "UNSUPPORTED"),
            (DCError(.invalidKey), "IDENTITY_LOST"),
            (DCError(.serverUnavailable), "TEMPORARILY_UNAVAILABLE"),
            (DCError(.invalidInput), "BACKEND_FAILURE"),
            (DCError(.unknownSystemFailure), "BACKEND_FAILURE"),
            (NSError(domain: "other", code: DCError.invalidKey.rawValue), "BACKEND_FAILURE"),
        ]
        for (error, code) in expected {
            XCTAssertEqual(AppAttest.errorCode(for: error), code, "\(error)")
        }
    }

    func testMalformedArgumentsAreRejected() {
        let bytes = FlutterStandardTypedData(bytes: Data([1]))
        for (method, dataArgument) in [("attestAppAttestKey", "challengeData"), ("signPossession", "data")] {
            XCTAssertEqual(errorCode(method, nil), "BACKEND_FAILURE")
            XCTAssertEqual(errorCode(method, ["alias": "", dataArgument: bytes]), "BACKEND_FAILURE")
            XCTAssertEqual(errorCode(method, ["alias": "key"]), "INVALID_CHALLENGE")
            XCTAssertEqual(errorCode(method, ["alias": "key", dataArgument: "text"]), "INVALID_CHALLENGE")
        }
    }

    private func errorCode(_ method: String, _ arguments: Any?) -> String? {
        var code: String?
        DeviceIdentityPlugin().handle(FlutterMethodCall(methodName: method, arguments: arguments)) {
            code = ($0 as? FlutterError)?.code
        }
        return code
    }
}
