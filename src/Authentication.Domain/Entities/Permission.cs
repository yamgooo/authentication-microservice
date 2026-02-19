namespace Authentication.Domain.Entities;

public class Permission
{
    public int Id { get; set; }
    public int? ParentId { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? Description { get; set; }
    public bool IsSystemLevel { get; set; } = false;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;

    public Permission? Parent { get; set; }
    public ICollection<Permission> Children { get; set; } = new List<Permission>();
    public ICollection<RolePermission> RolePermissions { get; set; } = new List<RolePermission>();
}