# Fingerprint Reader Setup

## Device

**Synaptics Prometheus MIS Touch Fingerprint Reader** (`06cb:00bd`) — supported natively by libfprint.

## Packages

```
fprintd
libfprint
pam_fprintd  # usually pulled in as a dependency
```

## Steps

### 1. Polkit rule

fprintd uses polkit for authorization. Create `/etc/polkit-1/rules.d/50-fprintd.rules`:

```javascript
polkit.addRule(function(action, subject) {
    if (action.id.indexOf("net.reactivated.fprint") == 0 &&
        subject.isInGroup("wheel")) {
        return polkit.Result.YES;
    }
});
```

Restart polkit after creating the file:

```bash
sudo systemctl restart polkit
```

### 2. Enable and start fprintd

```bash
sudo systemctl enable --now fprintd
```

### 3. Enroll fingerprints

```bash
fprintd-enroll $USER
```

Follow the prompts to scan your finger multiple times.

### 4. PAM configuration

Add the following as the **first line** in each relevant PAM file. This allows fingerprint auth with fallback to password.

**/etc/pam.d/sudo**
```
auth sufficient pam_fprintd.so
```

**/etc/pam.d/login**
```
auth sufficient pam_fprintd.so
```

**/etc/pam.d/sddm** (display manager)
```
auth sufficient pam_fprintd.so
```

> **Warning:** Keep a root TTY open (`Ctrl+Alt+F2`) before editing PAM files in case you need to revert.

## Troubleshooting

- **"Not Authorized" from fprintd-enroll**: Check that the polkit rule is syntactically correct and polkit has been restarted. Verify with `pkcheck --action-id net.reactivated.fprint.device.enroll --process $$`.
- **fprintd inactive**: Start the service with `sudo systemctl start fprintd`.
- **Broken terminal echo after pkcheck**: Run `stty sane` to restore terminal state.
