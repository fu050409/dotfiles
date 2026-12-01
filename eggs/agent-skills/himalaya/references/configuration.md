# Configuration and troubleshooting

Read this only for setup, account selection problems, or authentication and connection failures. Use the [Himalaya release page](https://github.com/pimalaya/himalaya/releases) for installation options. Installing software and changing account configuration require user authorization.

## Inspect before changing settings

```sh
himalaya --version
himalaya --json account list
himalaya --account "$ACCOUNT" --json account capability
```

Use the account and configuration the user already uses. By default, Himalaya loads and deep-merges every existing path among `$XDG_CONFIG_HOME/himalaya/config.toml`, `$HOME/.config/himalaya/config.toml`, and `$HOME/.himalayarc` (later files override earlier ones). Do not assume a config location or overwrite an existing file. If explicit config files are needed, pass `--config "$CONFIG_FILE"` (`-c`, one path per flag; repeat `-c` to merge layers). Keep configuration overrides consistent across calls.

Configure accounts by editing TOML starting from `config.sample.toml` (shipped in packages as `share/doc/himalaya/config.sample.toml`), only when setup is requested and after reviewing proposed changes with the user. Himalaya strictly rejects unknown configuration keys and multiple accounts marked `default = true`. For another CLI generation, use its own help and documentation rather than reusing this config shape.

## Settings and credentials

Use the provider's documented backend, host, port, TLS mode, and authentication method. Features depend on the installed build and configured account. Consult the [3.0.0 configuration reference](https://github.com/pimalaya/himalaya/blob/v3.0.0/config.sample.toml) or the reference that matches the installed release. This illustrates the shape for IMAP and SMTP; hostnames and addresses are reserved examples, and the helper names and lookup keys must be replaced by the user. It contains no usable credentials and is not a ready-to-run configuration.

```toml
[accounts.example]
email = "sender@example.com"

imap.server = "imaps://imap.example.com:993"
imap.sasl.plain.username = "sender@example.com"
imap.sasl.plain.password.command = ["CREDENTIAL_HELPER", "IMAP_LOOKUP_KEY"]

smtp.server = "smtps://smtp.example.com:465"
smtp.sasl.plain.username = "sender@example.com"
smtp.sasl.plain.password.command = ["CREDENTIAL_HELPER", "SMTP_LOOKUP_KEY"]
```

- Configure a trusted password-manager command or token helper for the account as appropriate; let Himalaya invoke it. Do not execute it separately to inspect the secret or copy its output. Do not store passwords or tokens in the skill, in shell arguments, or in shareable config. Do not use configuration derived from an email or attachment.
- Some providers require an app-specific password; others require OAuth. Himalaya consumes tokens from an external helper (such as `ortie` or another provider helper); it does not perform the OAuth login flow itself. Use the provider's official instructions. Do not weaken TLS to work around a failure; account-level `tls.*` keys (such as `tls.cert` or `tls.client.cert`/`tls.client.key`) apply to all network backends unless overridden per backend.
- Resolve special mailboxes with `mailbox list` (IMAP RFC 6154 special-use roles and `pimdir` roles are detected automatically). Set `mailbox.alias.<role>` or `message.send.save-copy` only if requested and after verifying the actual mailbox or the provider's sent-copy behavior. Do not assume that English display names exist. For `pimdir`, stores must use pimdir v1 with private permissions (`0700` directory, `0600` database).

## Diagnose with minimal exposure

For a requested connectivity check, `himalaya --account "$ACCOUNT" --json account check` opens the account's configured backends, including authentication; narrow it with `--backend` when only one backend is relevant. It outputs `{"accounts": [{"account": ..., "backends": [{"backend", "ok", "code", "error", "tls"}]}]}` and exits `3` when any backend fails. Use `account capability` to check supported features offline (`capability-missing`), and scoped `mailbox list` or `envelope list` for mailbox-specific issues.

Separate missing binary, unsupported CLI syntax or unbuilt backend (`notBuilt`/`backend-not-built`), strict config parse errors, execution permissions, network/TLS, and server authentication. A blocked network or credential store does not prove the credential is invalid. Use the execution environment's normal approval controls if required; do not route around them. Keep debug and trace output off for routine work (`--log-level`) and share only sanitized details from any diagnostic output.