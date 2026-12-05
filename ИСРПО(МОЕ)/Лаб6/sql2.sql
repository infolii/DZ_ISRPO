CREATE TABLE [users] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [full_name] NVARCHAR(150) NOT NULL,
    [login] NVARCHAR(50) NOT NULL UNIQUE,
    [password_hash] NVARCHAR(255) NOT NULL,
    [role] NVARCHAR(50) NOT NULL,
    [department] NVARCHAR(100),
    [email] NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE [categories] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [priorities] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [severities] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [statuses] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [tickets] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [created_at] DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    [closed_at] DATETIME2,
    [subject] NVARCHAR(200) NOT NULL,
    [description] NVARCHAR(MAX) NOT NULL,
    [assignee_id] INT,
    [requester_id] INT NOT NULL,
    [category_id] INT NOT NULL,
    [priority_id] INT NOT NULL,
    [severity_id] INT NOT NULL,
    [status_id] INT NOT NULL,
    [rejection_reason] NVARCHAR(MAX)
);

CREATE TABLE [comments] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [content] NVARCHAR(MAX) NOT NULL,
    [created_at] DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    [ticket_id] INT NOT NULL,
    [author_id] INT NOT NULL
);

CREATE TABLE [equipment] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(150) NOT NULL,
    [quantity] INT NOT NULL DEFAULT 0 CHECK ([quantity] >= 0)
);

CREATE TABLE [equipment_statuses] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [name] NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE [equipment_requests] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [description] NVARCHAR(255) NOT NULL,
    [quantity] INT NOT NULL CHECK ([quantity] > 0),
    [equipment_id] INT NOT NULL,
    [status_id] INT NOT NULL,
    [worker_id] INT NOT NULL,
    [admin_id] INT
);

CREATE TABLE [equipment_write_offs] (
    [id] INT IDENTITY(1,1) PRIMARY KEY,
    [quantity] INT NOT NULL CHECK ([quantity] > 0),
    [worker_id] INT NOT NULL,
    [equipment_id] INT NOT NULL,
    [ticket_id] INT NOT NULL
);

ALTER TABLE [tickets] ADD FOREIGN KEY([assignee_id]) REFERENCES [users]([id]);
ALTER TABLE [tickets] ADD FOREIGN KEY([requester_id]) REFERENCES [users]([id]);
ALTER TABLE [tickets] ADD FOREIGN KEY([category_id]) REFERENCES [categories]([id]);
ALTER TABLE [tickets] ADD FOREIGN KEY([priority_id]) REFERENCES [priorities]([id]);
ALTER TABLE [tickets] ADD FOREIGN KEY([severity_id]) REFERENCES [severities]([id]);
ALTER TABLE [tickets] ADD FOREIGN KEY([status_id]) REFERENCES [statuses]([id]);
ALTER TABLE [comments] ADD FOREIGN KEY([ticket_id]) REFERENCES [tickets]([id]);
ALTER TABLE [comments] ADD FOREIGN KEY([author_id]) REFERENCES [users]([id]);
ALTER TABLE [equipment_requests] ADD FOREIGN KEY([equipment_id]) REFERENCES [equipment]([id]);
ALTER TABLE [equipment_requests] ADD FOREIGN KEY([status_id]) REFERENCES [equipment_statuses]([id]);
ALTER TABLE [equipment_requests] ADD FOREIGN KEY([worker_id]) REFERENCES [users]([id]);
ALTER TABLE [equipment_requests] ADD FOREIGN KEY([admin_id]) REFERENCES [users]([id]);
ALTER TABLE [equipment_write_offs] ADD FOREIGN KEY([worker_id]) REFERENCES [users]([id]);
ALTER TABLE [equipment_write_offs] ADD FOREIGN KEY([equipment_id]) REFERENCES [equipment]([id]);
ALTER TABLE [equipment_write_offs] ADD FOREIGN KEY([ticket_id]) REFERENCES [tickets]([id]);
