# gha-workflows

Common GitHub Actions workflows used in wetransform projects.

## Traceable branch image tags

For branch builds, the Docker image is additionally tagged as `<branch>-<YYYYMMDD>T<HHmmss>-<sha>`, e.g. `master-20261113T153012-c9dfaf0`. The date/time is the committer date of the built commit in UTC, the sha is the short commit sha; a `/` in the branch name becomes `-`. Branch names longer than 104 characters get no such tag (Docker tags are limited to 128 characters). Unlike the plain branch tag, this tag identifies the exact commit an image was built from.

- **mise workflows:** only for builds using `docker-bake.hcl`. Not for publishes dispatched with an explicit version.
- **Dockerfile workflows:** enabled by default, in addition to the `tag` input. Disable it with `branch-tag: false`. Not added when a custom `checkout-ref` is used.
- No such tag is created for tag or pull request builds.

These tags are intended for development and test deployments. Production deployments should use release versions.

### Updating branch image tags with Renovate

Renovate's default Docker versioning does not understand these tags. Use a `regex` versioning in a package rule of the consuming repository:

```json
{
  "packageRules": [
    {
      "matchDatasources": ["docker"],
      "matchPackageNames": ["wetransform/<image>"],
      "versioning": "regex:^(?<compatibility>.+)-(?<major>\\d{8})(?:T(?<minor>\\d{6}))?-[0-9a-f]{7}$",
      "separateMajorMinor": false
    }
  ]
}
```

- The branch is treated as compatibility, so updates stay on the branch of the current tag.
- The date is treated as major and the time as minor version. `separateMajorMinor: false` makes Renovate propose only the newest tag instead of separate updates for the same and a newer day.
- Older tags without time (`<branch>-<YYYYMMDD>-<sha>`) are still matched and sort before timestamped tags of the same day.
- Alternative without these tags: pin the plain branch tag to a digest (`wetransform/<image>:master@sha256:…`) and let Renovate update the digest. This works, but the deployed version is not readable from the tag.

## Partial releases (Gradle)

The Gradle library and service workflows can create a release from a non-default branch (a "partial release" of only part of the changes on the default branch). The release is created by `wetransform/gha-gradle-semantic-release`; see its [README](https://github.com/wetransform/gha-gradle-semantic-release#partial-release-from-a-release-branch) for the how-to. By default the reverted changes are re-added on the default branch afterwards; this can be disabled with the `partial-release-readd: false` input of the workflows.

Known limitation: for services, a partial release also pushes the `:latest` image tag, because the `dockerPushImage` task of the wetransform conventions plugin pushes both the versioned tag and `:latest` (`dockerPushLatest` is only an alias that depends on it).

## Join a private network (NetBird)

The action `netbird-connect` joins a job to a private network ([NetBird](https://netbird.io)), and waits until one address and port in it answers. Use it for a job that has to reach something that is not open to the internet, for example to deploy over SSH. Join right before the step that needs the network, and leave right after it:

```yaml
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - name: Join the private network
        uses: wetransform/gha-workflows/.github/actions/netbird-connect@<sha> # <version>
        with:
          setup-key: ${{ secrets.NETBIRD_SETUP_KEY }}
          hostname: ci-deploy
          reach: 100.64.0.10:22

      - name: Deploy
        run: ./deploy.sh

      - name: Leave the private network
        if: always()
        run: docker rm -f netbird-ci
```

The action cannot clean up after itself, so the last step is always needed. It also works if joining failed.

| Input       | Description                                                                                                                                |
| ----------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `setup-key` | A NetBird setup key. It must be a GitHub secret, because GitHub hides only secrets in the log.                                             |
| `hostname`  | The job's name in NetBird: letters in lower case, digits and hyphens, 63 characters at most. Jobs that run at the same time may share one. |
| `reach`     | What has to answer before the job goes on: `<NetBird address>:<port>`. The address must be in NetBird's range, `100.64.0.0/10`.            |

All inputs are required.

- **Runner:** only GitHub-hosted Linux runners, for example `ubuntu-latest`. `docker rm -f` ends NetBird without a clean shutdown, so on a self-hosted runner firewall rules or the network interface could stay behind. The job keeps the runner's DNS, so use addresses, not NetBird's names.
- **Setup key:** use one that is reusable and creates ephemeral peers. NetBird then removes the job's entry by itself. Leave right after the step that needs the network, because until then later steps of the job can read the key with `docker inspect netbird-ci`.
- **Forks:** GitHub gives no secrets to workflows that run for a pull request from a fork, so these cannot join. Do not use the action with `pull_request_target`, which does get secrets.

If joining fails, the step shows the end of NetBird's log, without setup keys, and one of the messages below. NetBird's log can hold private addresses and names, and `reach` is in the job's log in any case, so in a public repository everybody can read them.

- **`NetBird did not connect within 60 seconds`:** NetBird did not accept the setup key (expired, revoked or used up), or the runner does not reach NetBird's servers. The log says which.
- **`NetBird is connected, but <reach> did not answer within 60 seconds`:** the job is in the network, but the port is not reachable. Either NetBird's access rules do not allow it for peers with this setup key, or the machine is not connected to NetBird, or nothing listens on the port.
