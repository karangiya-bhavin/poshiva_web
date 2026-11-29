using System;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;
using System.Web.SessionState;

public static class OtpHelper
{
    public static void Issue(HttpSessionState session, string email, string purpose)
    {
        if (session == null || string.IsNullOrWhiteSpace(email)) throw new ArgumentException("An email address is required.");

        var code = GenerateCode();
        using (var sha = SHA256.Create())
        {
            session["OtpHash"] = Convert.ToBase64String(sha.ComputeHash(Encoding.UTF8.GetBytes(code)));
        }
        session["OtpEmail"] = email.Trim().ToLowerInvariant();
        session["OtpPurpose"] = purpose;
        session["OtpExpiresUtc"] = DateTime.UtcNow.AddMinutes(GetInt("OtpExpiryMinutes", 10));
        session["OtpAttempts"] = 0;
        session["OtpVerified"] = false;
        session["OtpDisplayCode"] = code;
    }

    public static bool Verify(HttpSessionState session, string code, string purpose)
    {
        if (session == null || string.IsNullOrWhiteSpace(code) || !string.Equals(Convert.ToString(session["OtpPurpose"]), purpose, StringComparison.Ordinal)) return false;
        var attempts = Convert.ToInt32(session["OtpAttempts"] ?? 0) + 1;
        session["OtpAttempts"] = attempts;
        if (attempts > GetInt("OtpMaxAttempts", 5) || DateTime.UtcNow > (DateTime?)session["OtpExpiresUtc"] || Convert.ToBoolean(session["OtpVerified"] ?? false)) return false;

        using (var sha = SHA256.Create())
        {
            var actual = sha.ComputeHash(Encoding.UTF8.GetBytes(code.Trim()));
            var expected = Convert.FromBase64String(Convert.ToString(session["OtpHash"]));
            var valid = actual.Length == expected.Length;
            for (var i = 0; valid && i < actual.Length; i++) valid &= actual[i] == expected[i];
            if (valid) session["OtpVerified"] = true;
            return valid;
        }
    }

    private static string GenerateCode()
    {
        using (var rng = RandomNumberGenerator.Create())
        {
            var bytes = new byte[4]; rng.GetBytes(bytes);
            return (BitConverter.ToUInt32(bytes, 0) % 1000000).ToString("D6");
        }
    }

    private static int GetInt(string key, int fallback)
    {
        int value; return int.TryParse(ConfigurationManager.AppSettings[key], out value) && value > 0 ? value : fallback;
    }

    private static bool GetBool(string key, bool fallback)
    {
        bool value; return bool.TryParse(ConfigurationManager.AppSettings[key], out value) ? value : fallback;
    }
}
