IF NOT EXISTS (
    SELECT 1
    FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_NAME = 'user_leaderboard'
)
BEGIN
    CREATE TABLE user_leaderboard (
        leaderboard_id BIGINT IDENTITY(1,1) PRIMARY KEY,
        user_id BIGINT NOT NULL,
        points INT NOT NULL,
        [rank] INT NOT NULL,
        period_type VARCHAR(50) NOT NULL,
        generated_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT FK_user_leaderboard_users
            FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
        CONSTRAINT CK_user_leaderboard_period_type
            CHECK (period_type IN ('daily', 'weekly', 'monthly'))
    );
END;
