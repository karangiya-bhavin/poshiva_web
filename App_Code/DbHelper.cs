using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

/// <summary>
/// Enterprise Database Helper for POSHIVA Web Application.
/// Connects natively to Visual Studio LocalDB PoshivaDB.mdf located in ~/App_Data.
/// </summary>
public static class DbHelper
{
    private const int HashIterations = 100000;
    private const int SaltSize = 16;
    private const int HashSize = 32;

    private static readonly string ConnectionString = ConfigurationManager.ConnectionStrings["PoshivaDBConnection"] != null
        ? ConfigurationManager.ConnectionStrings["PoshivaDBConnection"].ConnectionString
        : @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PoshivaDB.mdf;Initial Catalog=PoshivaDB;Integrated Security=True;Connect Timeout=30;";

    /// <summary>
    /// Creates and opens a new SQL Server connection.
    /// </summary>
    public static SqlConnection GetOpenConnection()
    {
        var conn = new SqlConnection(ConnectionString);
        conn.Open();
        return conn;
    }

    public static SqlParameter Parameter(string name, object value)
    {
        return new SqlParameter(name, value ?? DBNull.Value);
    }

    /// <summary>
    /// Executes a SQL query and returns results in a DataTable.
    /// </summary>
    public static DataTable ExecuteQuery(string query, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnectionString))
        using (var cmd = new SqlCommand(query, conn))
        {
            cmd.CommandTimeout = GetCommandTimeout();
            if (parameters != null && parameters.Length > 0)
            {
                cmd.Parameters.AddRange(parameters);
            }

            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }
    }

    /// <summary>
    /// Executes an INSERT, UPDATE, or DELETE SQL statement.
    /// </summary>
    public static int ExecuteNonQuery(string commandText, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnectionString))
        using (var cmd = new SqlCommand(commandText, conn))
        {
            cmd.CommandTimeout = GetCommandTimeout();
            if (parameters != null && parameters.Length > 0)
            {
                cmd.Parameters.AddRange(parameters);
            }

            conn.Open();
            return cmd.ExecuteNonQuery();
        }
    }

    /// <summary>
    /// Executes a query and returns the first column of the first row.
    /// </summary>
    public static object ExecuteScalar(string query, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnectionString))
        using (var cmd = new SqlCommand(query, conn))
        {
            cmd.CommandTimeout = GetCommandTimeout();
            if (parameters != null && parameters.Length > 0)
            {
                cmd.Parameters.AddRange(parameters);
            }

            conn.Open();
            return cmd.ExecuteScalar();
        }
    }

    /// <summary>
    /// Verifies if the database connection can be established.
    /// </summary>
    public static bool TestConnection(out string message)
    {
        try
        {
            using (var conn = new SqlConnection(ConnectionString))
            {
                conn.Open();
                message = "Connected successfully to PoshivaDB (" + conn.Database + ").";
                return true;
            }
        }
        catch (Exception)
        {
            message = "The database is unavailable.";
            return false;
        }
    }

    public static string HashPassword(string password)
    {
        if (string.IsNullOrEmpty(password))
        {
            throw new ArgumentException("Password is required.", "password");
        }

        var salt = new byte[SaltSize];
        using (var rng = RandomNumberGenerator.Create())
        {
            rng.GetBytes(salt);
        }

        using (var deriveBytes = new Rfc2898DeriveBytes(password, salt, HashIterations))
        {
            var hash = deriveBytes.GetBytes(HashSize);
            return string.Format("PBKDF2-SHA256:{0}:{1}:{2}", HashIterations,
                Convert.ToBase64String(salt), Convert.ToBase64String(hash));
        }
    }

    public static bool VerifyPassword(string password, string encodedHash)
    {
        if (string.IsNullOrEmpty(password) || string.IsNullOrEmpty(encodedHash))
        {
            return false;
        }

        var parts = encodedHash.Split(':');
        if (parts.Length != 4 || parts[0] != "PBKDF2-SHA256")
        {
            return false;
        }

        int iterations;
        if (!int.TryParse(parts[1], out iterations) || iterations < 10000)
        {
            return false;
        }

        try
        {
            var salt = Convert.FromBase64String(parts[2]);
            var expected = Convert.FromBase64String(parts[3]);
            using (var deriveBytes = new Rfc2898DeriveBytes(password, salt, iterations))
            {
                var actual = deriveBytes.GetBytes(expected.Length);
                return FixedTimeEquals(actual, expected);
            }
        }
        catch (FormatException)
        {
            return false;
        }
    }

    private static bool FixedTimeEquals(byte[] left, byte[] right)
    {
        if (left == null || right == null || left.Length != right.Length)
        {
            return false;
        }

        var result = 0;
        for (var i = 0; i < left.Length; i++)
        {
            result |= left[i] ^ right[i];
        }

        return result == 0;
    }

    private static int GetCommandTimeout()
    {
        int timeout;
        return int.TryParse(ConfigurationManager.AppSettings["DbCommandTimeoutSeconds"], out timeout) && timeout > 0
            ? timeout
            : 30;
    }
}
