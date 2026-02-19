CREATE TABLE tenants (
                         id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                         name VARCHAR(100) NOT NULL,
                         subdomain VARCHAR(50) UNIQUE NOT NULL,
                         connection_string VARCHAR(500) NOT NULL,
                         is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
                       id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       name VARCHAR(255) NOT NULL,
                       lastname VARCHAR(255) NOT NULL DEFAULT '',
                       email VARCHAR(255) UNIQUE NOT NULL,
                       password_hash VARCHAR(255) NOT NULL,
                       created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
                             id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                             parent_id INT REFERENCES permissions(id) ON DELETE CASCADE,
                             name VARCHAR(100) UNIQUE NOT NULL,
                             description TEXT,
                             is_system_level BOOLEAN DEFAULT FALSE,
                             created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
                       id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       tenant_id INT REFERENCES tenants(id) ON DELETE CASCADE,
                       name VARCHAR(100) NOT NULL,
                       description TEXT,
                       created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
                       UNIQUE (tenant_id, name)
);

CREATE TABLE role_permissions (
                                  role_id INT REFERENCES roles(id) ON DELETE CASCADE,
                                  permission_id INT REFERENCES permissions(id) ON DELETE CASCADE,
                                  PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE user_roles (
                            id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                            user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                            role_id INT NOT NULL REFERENCES roles(id) ON DELETE CASCADE,
                            tenant_id INT REFERENCES tenants(id) ON DELETE CASCADE,
                            UNIQUE(user_id, role_id, tenant_id)
);

CREATE INDEX idx_permissions_parent_id ON permissions(parent_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_tenant_id ON user_roles(tenant_id);