import JWTKit

struct AuthenticationJWTPayload: JWTPayload {
    var aud: AudienceClaim
    var sub: SubjectClaim
    var exp: ExpirationClaim

    func verify(using _: some JWTAlgorithm) async throws {
        try exp.verifyNotExpired()
    }
}
