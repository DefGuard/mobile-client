import Flutter
import Foundation

public class DeviceIdentityPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: "net.defguard.device_identity_plugin",
            binaryMessenger: registrar.messenger()
        )
        registrar.addMethodCallDelegate(DeviceIdentityPlugin(), channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "createAppAttestKey":
            run(result) { try await AppAttest.createKey() }
        case "attestAppAttestKey":
            sign(call, dataArgument: "challengeData", result: result, operation: AppAttest.attest)
        case "signPossession":
            sign(call, dataArgument: "data", result: result, operation: AppAttest.assert)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func sign(
        _ call: FlutterMethodCall,
        dataArgument: String,
        result: @escaping FlutterResult,
        operation: @escaping (String, Data) async throws -> Data
    ) {
        let arguments = call.arguments as? [String: Any]
        guard let keyId = arguments?["alias"] as? String, !keyId.isEmpty else {
            return result(FlutterError(code: "BACKEND_FAILURE", message: "Identity alias is required", details: nil))
        }
        guard let data = arguments?[dataArgument] as? FlutterStandardTypedData else {
            return result(
                FlutterError(code: "INVALID_CHALLENGE", message: "\(dataArgument) must be a byte array", details: nil)
            )
        }
        run(result) { FlutterStandardTypedData(bytes: try await operation(keyId, data.data)) }
    }

    private func run(_ result: @escaping FlutterResult, operation: @escaping () async throws -> Any) {
        // Flutter accepts results only on the main thread.
        Task { @MainActor in
            do {
                result(try await operation())
            } catch {
                result(
                    FlutterError(
                        code: AppAttest.errorCode(for: error),
                        message: error.localizedDescription,
                        details: nil
                    )
                )
            }
        }
    }
}
