# Security policy — claude-skills

Report suspected vulnerabilities privately to **elunalab@gmail.com**, with the
repository name in the subject. Include the affected commit/path, a minimal
reproduction using fictional data and the expected security boundary. Do not
open public issues containing credentials, customer records or exploit details
for an unresolved production vulnerability. If private vulnerability reporting
is available on GitHub, that channel is also appropriate.

Test only systems and accounts you are authorized to use. Coordinate disclosure
after containment and a verified fix. Removing a value from the current code
does not revoke it or remove it from history; rotate exposed credentials at the
provider before considering history cleanup. History rewrites require a backup,
impact review and explicit authorization.

## Checks before committing

Install the optional `pre-commit` developer tool, then run `pre-commit install`
inside this repository. The checked-in hook pins the official Gitleaks source
to a commit and scans staged changes with full secret redaction. It does not
install a production service, run a recurring job or replace provider-side
credential revocation. The first local hook setup may download/build its tools.

Run `pre-commit run --all-files` to inspect the current tracked files. For full
reachable history, use `gitleaks git --redact=100 --log-opts="--all" .`.
Investigate findings privately; a scanner execution error is not proof of a
credential leak. Keep exact, reviewed false-positive exceptions narrowly scoped.

Use ignored local environment/configuration files for credentials. Examples must
contain empty values or clearly fictional placeholders. Do not commit customer
exports, database dumps, authenticated webhook URLs or screenshots with secrets.
