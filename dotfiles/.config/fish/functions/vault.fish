# ---- Encrypted Vault Configuration ----

set -g VAULT_STORAGE "$HOME/.local/share/.private/vault"
set -g VAULT_MOUNT "$HOME/Templates/Memories"

# ---- Unlock Vault ----

function vault-open
    # Already unlocked?
    if mountpoint -q "$VAULT_MOUNT"
        echo "Vault is already unlocked."
        return 0
    end

    # Create mountpoint if missing
    mkdir -p "$VAULT_MOUNT"
    or return 1

    # Refuse to mount over existing files
    if test (count (ls -A "$VAULT_MOUNT" 2>/dev/null)) -gt 0
        echo "Error: Mountpoint is not empty."
        return 1
    end

    echo "Unlocking vault..."

    gocryptfs "$VAULT_STORAGE" "$VAULT_MOUNT"
    set -l result $status

    if test $result -ne 0
        rmdir "$VAULT_MOUNT" 2>/dev/null
        echo "Vault unlock failed."
        return $result
    end

    echo "Vault unlocked successfully."
end

# ---- Lock Vault ----

function vault-lock
    if not mountpoint -q "$VAULT_MOUNT"
        echo "Vault is already locked."

        # Remove an empty leftover mountpoint
        rmdir "$VAULT_MOUNT" 2>/dev/null
        return 0
    end

    echo "Locking vault..."

    fusermount3 -u "$VAULT_MOUNT"
    or begin
        echo "Could not unmount vault. Check for open files."
        return 1
    end

    # Remove only the empty mountpoint
    rmdir "$VAULT_MOUNT"
    or begin
        echo "Vault locked, but mountpoint could not be removed."
        return 1
    end

    echo "Vault locked successfully."
end

# ---- Vault Status ----

function vault-status
    if mountpoint -q "$VAULT_MOUNT"
        echo "Vault: UNLOCKED"
        echo "Location: $VAULT_MOUNT"
    else
        echo "Vault: LOCKED"
        echo "Encrypted storage: $VAULT_STORAGE"
    end
end
