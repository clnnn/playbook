# Playbook

## Development flows

### Frame the problem

_Not decided yet._

### Greenfield project

_Not decided yet._

## Installation

1. Install the playbook skills with [APM](https://microsoft.github.io/apm/getting-started/installation/). This also pulls in the third-party skills the playbook depends on.
```sh
apm install clnnn/playbook
```

2. Run the setup
```sh
/setup-playbook
```

## Developing the playbook

The playbook's own skills live in `.apm/skills/`. Third-party skills are declared in `apm.yml` and pinned in `apm.lock.yaml`. `.claude/skills/` and `.agents/skills/` are generated from both: don't edit them by hand.

After editing a skill or `apm.yml`, redeploy and check:
```sh
apm install --target claude,agent-skills
apm audit --ci
```

Commit the generated folders together with the source change.
