import JWTKit

struct SignatureCertificateJWTPayload: JWTPayload {
    var cAt: IssuedAtClaim
    var exp: ExpirationClaim
    var hash: String

    func verify(using _: some JWTAlgorithm) async throws {
        try exp.verifyNotExpired()
    }
}
