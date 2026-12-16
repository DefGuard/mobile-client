import CryptoKit
import DeviceCheck
import Foundation

enum AppAttest {
    static func createKey() async throws -> String {
        try await supportedService().generateKey()
    }

    static func attest(keyId: String, data: Data) async throws -> Data {
        try await supportedService().attestKey(keyId, clientDataHash: sha256(data))
    }

    static func assert(keyId: String, data: Data) async throws -> Data {
        try await supportedService().generateAssertion(keyId, clientDataHash: sha256(data))
    }

    /// Names match `IdentityErrorCode` in Dart.
    static func errorCode(for error: Error) -> String {
        switch (error as? DCError)?.code {
        case .featureUnsupported: return "UNSUPPORTED"
        case .invalidKey: return "IDENTITY_LOST"
        case .serverUnavailable: return "TEMPORARILY_UNAVAILABLE"
        default: return "BACKEND_FAILURE"
        }
    }

    private static func supportedService() throws -> DCAppAttestService {
        let service = DCAppAttestService.shared
        guard service.isSupported else { throw DCError(.featureUnsupported) }
        return service
    }

    private static func sha256(_ data: Data) -> Data {
        Data(SHA256.hash(data: data))
    }
}
