## [4.11.0](https://github.com/wetransform/gha-workflows/compare/v4.10.0...v4.11.0) (2026-12-25)

### Features

* add a step that joins a job to the private network ([267277e](https://github.com/wetransform/gha-workflows/commit/267277e2656493ddbb694ae212ac0b8b80a52300))

### Bug Fixes

* **deps:** update all non-major dependencies ([3452ad9](https://github.com/wetransform/gha-workflows/commit/3452ad934413b08c9ef54e9ce055baf10dbd8800))
* **deps:** update all non-major dependencies ([eae7588](https://github.com/wetransform/gha-workflows/commit/eae7588f07b1c4bdbb0fb72f32d3147c2a8d9add))
* **deps:** update all non-major dependencies ([b0b5a91](https://github.com/wetransform/gha-workflows/commit/b0b5a91cfc7aad33002fa1d0070cd30fbe470700))

## [4.10.0](https://github.com/wetransform/gha-workflows/compare/v4.9.1...v4.10.0) (2026-12-04)

### Features

* **mise:** optional Gradle dependency cache for the release workflow ([cdd40e7](https://github.com/wetransform/gha-workflows/commit/cdd40e766744f2117f9763d5e9a5379a2935b68b))
* **mise:** optional Gradle dependency cache, filled by mise-gradle-cache.yml ([1fd26c6](https://github.com/wetransform/gha-workflows/commit/1fd26c6b02793ab3100577327509a35d453e8b9d))

### Bug Fixes

* **deps:** update all non-major dependencies ([1affb48](https://github.com/wetransform/gha-workflows/commit/1affb48e9e33950d5c7e5a8ee9a7768df4a08517))

## [4.9.1](https://github.com/wetransform/gha-workflows/compare/v4.9.0...v4.9.1) (2026-11-25)

### Bug Fixes

* **deps:** update all non-major dependencies ([7cf5607](https://github.com/wetransform/gha-workflows/commit/7cf5607e8d6798faafa8d7e893bcd7061929f3b0))

### Performance Improvements

* **workflows:** free disk space in the background ([3f6fa5f](https://github.com/wetransform/gha-workflows/commit/3f6fa5faebfe7bce345804f46bb30c1ef623d781))

## [4.9.0](https://github.com/wetransform/gha-workflows/compare/v4.8.1...v4.9.0) (2026-11-24)

### Features

* **mise:** cache node_modules for the npm variant ([d494f7c](https://github.com/wetransform/gha-workflows/commit/d494f7c3829eb22902f6e06612bdd5dadaaf96cf)), closes [ING-5468](https://wetransform.atlassian.net/browse/ING-5468)

## [4.8.1](https://github.com/wetransform/gha-workflows/compare/v4.8.0...v4.8.1) (2026-11-23)

### Bug Fixes

* **deps:** update all non-major dependencies ([06de53c](https://github.com/wetransform/gha-workflows/commit/06de53cae44def810684bb68782b0fc491501add))
* **deps:** update all non-major dependencies ([658f1ef](https://github.com/wetransform/gha-workflows/commit/658f1efd42e8f59de48d82f51230d7f03a0b780e))
* **deps:** update hk ([8ef8ead](https://github.com/wetransform/gha-workflows/commit/8ef8ead993d3ee42f4aeff0f16d853f0d23d13cc))
* **deps:** update wetransform/gha-trivy action to v3.0.2 ([e8bd3bf](https://github.com/wetransform/gha-workflows/commit/e8bd3bf3f5102cbd8c3ae813b46a1cbfb428861b))
* free disk space in all workflows that run vulnerability scans ([21d80e4](https://github.com/wetransform/gha-workflows/commit/21d80e4acabecddbc9423364b60e842e085379eb))
* **gradle-service:** free disk space on GitHub-hosted runners ([b9e87eb](https://github.com/wetransform/gha-workflows/commit/b9e87eb38ed0610a2649576062a65b250474f896))

## [4.8.0](https://github.com/wetransform/gha-workflows/compare/v4.7.2...v4.8.0) (2026-11-13)

### Features

* **dockerfile:** add traceable <branch>-<date>T<time>-<sha> image tag ([9ac34c9](https://github.com/wetransform/gha-workflows/commit/9ac34c905b9ec466bdb08a179ee672a97446cc47))
* **mise:** add commit time to traceable branch image tag ([50039c2](https://github.com/wetransform/gha-workflows/commit/50039c2ba188dbf50cba7e96466f918c15b4d8ff))

### Bug Fixes

* **deps:** update all non-major dependencies ([c9dfaf0](https://github.com/wetransform/gha-workflows/commit/c9dfaf0fbd7b046b25b470bb354a22822793e108))

## [4.7.2](https://github.com/wetransform/gha-workflows/compare/v4.7.1...v4.7.2) (2026-11-03)

### Bug Fixes

* **deps:** update all non-major dependencies ([3fb1f42](https://github.com/wetransform/gha-workflows/commit/3fb1f424e0f0e0f74769121fa51092d1d1f8c1ae))
* **deps:** update all non-major dependencies ([6e52fa4](https://github.com/wetransform/gha-workflows/commit/6e52fa4a6efc2a269fbcf593d6453730edc9b1f2))
* **deps:** update all non-major dependencies ([5a2524a](https://github.com/wetransform/gha-workflows/commit/5a2524afcc42b31662f45bfc2de951fe5923bb39))

## [4.7.1](https://github.com/wetransform/gha-workflows/compare/v4.7.0...v4.7.1) (2026-10-23)

### Bug Fixes

* **deps:** update all non-major dependencies ([62726aa](https://github.com/wetransform/gha-workflows/commit/62726aa4afb0a5cde2b538375db56efecbc4e0f0))

## [4.7.0](https://github.com/wetransform/gha-workflows/compare/v4.6.2...v4.7.0) (2026-10-23)

### Features

* pass partial release options to gradle release ([2ecd38f](https://github.com/wetransform/gha-workflows/commit/2ecd38f8987866b13967a2fcfe91aefcc42eea54))

### Bug Fixes

* **deps:** update all non-major dependencies ([3ee23d4](https://github.com/wetransform/gha-workflows/commit/3ee23d4e88dfe2b394d0fca817b7ddd7585dafaa))
* **deps:** update all non-major dependencies ([4ff9e9c](https://github.com/wetransform/gha-workflows/commit/4ff9e9c07519271cd3b66db101f052bd0687e83b))
* **deps:** update cycjimmy/semantic-release-action action to v7 ([0a4269b](https://github.com/wetransform/gha-workflows/commit/0a4269b7c78739f8e75dde1f70270b999f725c72))
* **deps:** update cycjimmy/semantic-release-action action to v8 ([5dea5d5](https://github.com/wetransform/gha-workflows/commit/5dea5d57cabe51e071553a77ec18fce8ece319ef))

## [4.6.2](https://github.com/wetransform/gha-workflows/compare/v4.6.1...v4.6.2) (2026-10-01)

### Bug Fixes

* **deps:** update actions/setup-java action to v6 ([1cc29a5](https://github.com/wetransform/gha-workflows/commit/1cc29a5b2dd18dea9b31b0b90edec8c08b296970))
* **deps:** update all non-major dependencies ([3ecc8f5](https://github.com/wetransform/gha-workflows/commit/3ecc8f5e376ae18355366f530ad0ad64b0bcbe91))
* **deps:** update all non-major dependencies ([1544632](https://github.com/wetransform/gha-workflows/commit/1544632ef270384b26bd9c4963482caf1e5e6010))
* **deps:** update all non-major dependencies ([1391248](https://github.com/wetransform/gha-workflows/commit/139124873078109bd83fbf84f5c19276dd52384a))
* **deps:** update dependency jdx/mise to v2026.9.14 ([5b4b0a4](https://github.com/wetransform/gha-workflows/commit/5b4b0a4769445c3b06f6860e763d22f2047fc6e5))
* **deps:** update jdx/mise-action action to v5 ([f36e2bb](https://github.com/wetransform/gha-workflows/commit/f36e2bbf065918d5f8462ed7c4bae0184b8cd12a))
* **mise-release:** exclude node_modules from npm release commit assets ([d79d087](https://github.com/wetransform/gha-workflows/commit/d79d087d26de3ea7b32490e350f15d35290452e0))

## [4.6.1](https://github.com/wetransform/gha-workflows/compare/v4.6.0...v4.6.1) (2026-08-17)

### Bug Fixes

* **deps:** update all non-major dependencies ([cf9e871](https://github.com/wetransform/gha-workflows/commit/cf9e871ba003d4fa7a59b1cde27c381227f1c730))
* **deps:** update jdx/mise-action action to v4.2.5 ([9a8018a](https://github.com/wetransform/gha-workflows/commit/9a8018a557bc44317e6dd9deec6e34d8cb6ff450))
* **dockerfile:** prevent conflict for vulnerability scans on multiple images ([3128b39](https://github.com/wetransform/gha-workflows/commit/3128b39e6fc1e68a7e10ecd412f58b3e9bea8c84))

## [4.6.0](https://github.com/wetransform/gha-workflows/compare/v4.5.0...v4.6.0) (2026-08-13)

### Features

* **dockerfile:** support submodules configuration ([65d9e32](https://github.com/wetransform/gha-workflows/commit/65d9e3293f74291e72249d9e914c10de7e6986ba))

## [4.5.0](https://github.com/wetransform/gha-workflows/compare/v4.4.0...v4.5.0) (2026-08-13)

### Features

* **mise-release:** support release.commit-assets in .wetf-ci.yml ([47d4e14](https://github.com/wetransform/gha-workflows/commit/47d4e1404238660814bc651c308dbaa89455567c))
* **mise:** add traceable <branch>-<date>-<sha> Docker tag ([cb7810a](https://github.com/wetransform/gha-workflows/commit/cb7810ab0d73105d3392a3611a47a2eebc063e3e))

### Bug Fixes

* **deps:** update dependency jdx/mise to v2026.8.5 ([7d9c5ad](https://github.com/wetransform/gha-workflows/commit/7d9c5add339d18051fa9096fdc17406f186d67bd))

## [4.4.0](https://github.com/wetransform/gha-workflows/compare/v4.3.1...v4.4.0) (2026-08-12)

### Features

* upload HTML test reports as artifact in mise workflow ([8bef91e](https://github.com/wetransform/gha-workflows/commit/8bef91e85752e95aaf5cd159010bce432216d0ab))

### Bug Fixes

* **deps:** update all non-major dependencies ([cc4f5e1](https://github.com/wetransform/gha-workflows/commit/cc4f5e1ebab175c9347561c6630a95454a8c752d))
* **deps:** update all non-major dependencies ([f201699](https://github.com/wetransform/gha-workflows/commit/f20169971c91dbb5c99b854f4669ee8d85cec37f))
* **deps:** update semantic-release monorepo ([f72ff87](https://github.com/wetransform/gha-workflows/commit/f72ff87c143639bdd9c3d3ca7972ad368c8ed9f3))
* **deps:** update wetransform/gha-trivy action to v3 ([9eb8ddb](https://github.com/wetransform/gha-workflows/commit/9eb8ddb394ddea96697e9e527e6069b79da65f99))
* expand configured report path globs without word splitting ([20c3381](https://github.com/wetransform/gha-workflows/commit/20c33819442675e660cd8a69e2186003e9418564))
* publish JUnit test report also when mise task fails ([c722407](https://github.com/wetransform/gha-workflows/commit/c722407fdd559026b43038318d7c84dd9f73867a))

## [4.3.1](https://github.com/wetransform/gha-workflows/compare/v4.3.0...v4.3.1) (2026-07-30)

### Bug Fixes

* **deps:** update dependency wetransform/hk-config to v2.5.0 ([f1c2a39](https://github.com/wetransform/gha-workflows/commit/f1c2a395fb5c19a67ca26c37470cc36937eabe73))
* **mise-release:** pin conventional-changelog-conventionalcommits to 9.x ([aea6782](https://github.com/wetransform/gha-workflows/commit/aea6782ecb21e92be4e5c54c13c3483ee4ccf8a9))

## [4.3.0](https://github.com/wetransform/gha-workflows/compare/v4.2.2...v4.3.0) (2026-07-30)

### Features

* **mise-release:** attach release assets from .wetf-ci.yml ([0fc3726](https://github.com/wetransform/gha-workflows/commit/0fc37262fa171a215ca5f1e26806ab5fbfbc6883))

## [4.2.2](https://github.com/wetransform/gha-workflows/compare/v4.2.1...v4.2.2) (2026-07-30)

### Bug Fixes

* **deps:** update actions/setup-node action to v7 ([798c67f](https://github.com/wetransform/gha-workflows/commit/798c67f0ae0094d9a4d61f796e7d6fd27f0022be))
* **deps:** update all non-major dependencies ([58d29c3](https://github.com/wetransform/gha-workflows/commit/58d29c32564bb3e417e8fb2a876c48057f2ac1a9))
* **mise:** configuring variant should not be required ([3455cae](https://github.com/wetransform/gha-workflows/commit/3455cae627594a79003528479374ad19b7b37672))
* **mise:** use client-id instead of deprecated app-id ([c5fe756](https://github.com/wetransform/gha-workflows/commit/c5fe756a889a4fb0b628bb1116421487dc5cf3d1))

## [4.2.1](https://github.com/wetransform/gha-workflows/compare/v4.2.0...v4.2.1) (2026-07-09)

### Bug Fixes

* **deps:** update wetransform/gha-trivy action to v2.7.0 ([06a154d](https://github.com/wetransform/gha-workflows/commit/06a154d3c46194b1ff8d70bc61e9c1fa384c92f7))

## [4.2.0](https://github.com/wetransform/gha-workflows/compare/v4.1.6...v4.2.0) (2026-07-09)

### Features

* log in to Docker Hardened Images ([c64dd65](https://github.com/wetransform/gha-workflows/commit/c64dd657ef651bc618ad7c282174b1cf21e50984))

## [4.1.6](https://github.com/wetransform/gha-workflows/compare/v4.1.5...v4.1.6) (2026-07-09)

### Bug Fixes

* **deps:** update actions/cache action to v6 ([c707212](https://github.com/wetransform/gha-workflows/commit/c7072125095df700fad08effb72aef06e0cf3fe1))
* **deps:** update actions/checkout action to v7 ([1a82953](https://github.com/wetransform/gha-workflows/commit/1a8295356e26bf5aa50de03e26b6e78b683250d7))
* **deps:** update all non-major dependencies ([c2042b6](https://github.com/wetransform/gha-workflows/commit/c2042b6f13b863104d06e7d614535de51a583707))
* **deps:** update dependency conventional-changelog-conventionalcommits to v10 ([961fa4f](https://github.com/wetransform/gha-workflows/commit/961fa4fdc2299d05c2986b5e4c7507efd8cd586d))

## [4.1.5](https://github.com/wetransform/gha-workflows/compare/v4.1.4...v4.1.5) (2026-07-07)

### Bug Fixes

* **deps:** update actions/cache action to v5.0.5 ([353d1fe](https://github.com/wetransform/gha-workflows/commit/353d1fefa03b5f08d1573ffbae0cc6d1a83c7c31))
* **deps:** update actions/setup-node action to v6.4.0 ([a565486](https://github.com/wetransform/gha-workflows/commit/a565486045834d771cfaca1748128d1822cb1092))
* **deps:** update all non-major dependencies ([9b65b03](https://github.com/wetransform/gha-workflows/commit/9b65b03ad07782cc52fa1638e864004d7d0345a0))
* **deps:** update all non-major dependencies ([4257cdc](https://github.com/wetransform/gha-workflows/commit/4257cdce9b9fcadafb114340bd12060b9442219d))
* **deps:** update all non-major dependencies ([3878f18](https://github.com/wetransform/gha-workflows/commit/3878f18c8b541fc05d7c87ef17005d17bb13ca35))
* **deps:** update dependency cyclonedx/cyclonedx-cli to v0.31.0 ([cb66e40](https://github.com/wetransform/gha-workflows/commit/cb66e40d80df28e79d229b51046bad76bd3bface))
* **deps:** update mikepenz/action-junit-report action to v6.4.1 ([c9346da](https://github.com/wetransform/gha-workflows/commit/c9346da856ef0ac82165bdc89661b4bd86cd9362))
* evaluate hk config with the official pkl CLI ([1bbfd96](https://github.com/wetransform/gha-workflows/commit/1bbfd9698daa9b3467153df038115207d4930e63))
* skip hk git hooks when semantic-release commits and pushes ([b5be89d](https://github.com/wetransform/gha-workflows/commit/b5be89d7fb29a8f910d365d6f3745075f372e64a))

## [4.1.4](https://github.com/wetransform/gha-workflows/compare/v4.1.3...v4.1.4) (2026-04-16)

### Bug Fixes

* **deps:** update all non-major dependencies ([2833b29](https://github.com/wetransform/gha-workflows/commit/2833b293c4f20f6585f52f67e1d0b0fcb8e8f551))
* **deps:** update gradle/actions action to v6 ([262f0dd](https://github.com/wetransform/gha-workflows/commit/262f0dd013d4632e60d2ace2d9f45269e686f84c))

## [4.1.3](https://github.com/wetransform/gha-workflows/compare/v4.1.2...v4.1.3) (2026-03-20)

### Bug Fixes

* **deps:** update all non-major dependencies ([72626c6](https://github.com/wetransform/gha-workflows/commit/72626c677d9690fe1eef83dde55283e7d8c15957))
* image scan is not a deployment ([8905961](https://github.com/wetransform/gha-workflows/commit/8905961b66d080b723574377917fb9a2d55fa3e0))

## [4.1.2](https://github.com/wetransform/gha-workflows/compare/v4.1.1...v4.1.2) (2026-03-16)

### Bug Fixes

* **deps:** update actions/create-github-app-token action to v3 ([7de660e](https://github.com/wetransform/gha-workflows/commit/7de660ec95bb0313c658393509a68ff5dc29e2af))
* **deps:** update actions/download-artifact action to v8.0.1 ([a3671ae](https://github.com/wetransform/gha-workflows/commit/a3671aef61abd79db3c429d9e485f04a9d649084))
* **deps:** update all non-major dependencies ([092364a](https://github.com/wetransform/gha-workflows/commit/092364a7d6185f7d43e05f874e983847a33274b3))
* **deps:** update docker/bake-action action to v7 ([a4988ad](https://github.com/wetransform/gha-workflows/commit/a4988ad9474be5f57f448ad6583b31a19926e1a3))
* **deps:** update docker/build-push-action action to v7 ([a532aef](https://github.com/wetransform/gha-workflows/commit/a532aefe587df363d279f0261ced09e26e4da13b))
* **deps:** update docker/login-action action to v4 ([70b0baf](https://github.com/wetransform/gha-workflows/commit/70b0bafb3b6db8ed316576ffe17a24f7dc341c12))
* **deps:** update docker/metadata-action action to v6 ([c44428b](https://github.com/wetransform/gha-workflows/commit/c44428b4049bee7343f6dc0d2f7590bc2b28bf1d))
* **deps:** update jdx/mise-action action to v4 ([e184750](https://github.com/wetransform/gha-workflows/commit/e1847502b32afa772893baa7464ce615230fa835))
* **gradle-service:** support arbitrary paths to multi-module projects ([cb20c1c](https://github.com/wetransform/gha-workflows/commit/cb20c1c781d89f4e030545e7672eceefec3b27ef))

## [4.1.1](https://github.com/wetransform/gha-workflows/compare/v4.1.0...v4.1.1) (2026-03-03)

### Bug Fixes

* **deps:** update all non-major dependencies ([04b14da](https://github.com/wetransform/gha-workflows/commit/04b14da044547d39278729a0af9a8161b7423603))
* **deps:** update github artifact actions ([658ba4a](https://github.com/wetransform/gha-workflows/commit/658ba4a6a8a4920bcba8f8a3ba37360b83d8cdfd))
* **deps:** update wetransform/gha-trivy action to v2.5.2 ([3ba4c16](https://github.com/wetransform/gha-workflows/commit/3ba4c16c6690858ff5572b67ffb86ec9434c6acf))
* link to report in slack message on more than 10 secrets ([7221012](https://github.com/wetransform/gha-workflows/commit/722101203ab5d5125762480b6f4a1990e832ccf0)), closes [ING-5087](https://wetransform.atlassian.net/browse/ING-5087)

## [4.1.0](https://github.com/wetransform/gha-workflows/compare/v4.0.0...v4.1.0) (2026-02-27)

### Features

* add secret scanning workflow ([4c99591](https://github.com/wetransform/gha-workflows/commit/4c995914f6f85040040577211cf69303ca1307e7)), closes [ING-5087](https://wetransform.atlassian.net/browse/ING-5087)

### Bug Fixes

* **deps:** update all non-major dependencies ([b385013](https://github.com/wetransform/gha-workflows/commit/b38501319201f39a39e4f1671a86f8402ad04b50))
* **deps:** update gradle/actions action to v5.0.2 ([6e75c3c](https://github.com/wetransform/gha-workflows/commit/6e75c3c35b18da23426badbedb7d8371674525e2))

## [4.0.0](https://github.com/wetransform/gha-workflows/compare/v3.8.3...v4.0.0) (2026-02-05)

### ⚠ BREAKING CHANGES

* **gradle:** Behavior of skip-build parameter for gradle-library.yml
and gradle-service.yml workflows changed.

### Features

* **gradle:** allow skipping build check for publish/release ([6804e39](https://github.com/wetransform/gha-workflows/commit/6804e39cf3102e725b47d5d92c05667b04a937ea))

### Bug Fixes

* **deps:** update all non-major dependencies ([2bc0db9](https://github.com/wetransform/gha-workflows/commit/2bc0db91211d2f5b05b0a87916e20c146703f420))
* **deps:** update all non-major dependencies ([58d9c44](https://github.com/wetransform/gha-workflows/commit/58d9c4464525d18dd2d5496e427755ace5f056e9))
* **deps:** update all non-major dependencies ([f7f77d7](https://github.com/wetransform/gha-workflows/commit/f7f77d7ed739fb0c92fdb2a60375932a7dd53a3f))
* **deps:** update dependency wetransform/hk-config to v2 ([368a215](https://github.com/wetransform/gha-workflows/commit/368a215e1d69779eefd1dcd4818f29499222168e))
* **deps:** update jdx/mise-action action to v3.6.0 ([f7fe36d](https://github.com/wetransform/gha-workflows/commit/f7fe36d822cae44409f4198e3a8b6450dceb9ee2))
* **deps:** update mikepenz/action-junit-report action to v6.1.0 ([2943946](https://github.com/wetransform/gha-workflows/commit/294394674cfd047c9e00b3ba7ff5d9e7fd0b609a))

## [3.8.3](https://github.com/wetransform/gha-workflows/compare/v3.8.2...v3.8.3) (2025-12-15)

### Bug Fixes

* **deps:** update actions/cache action to v5 ([7dc3fe7](https://github.com/wetransform/gha-workflows/commit/7dc3fe7bcb1e28e9eb84de2c13c361b702d0013e))
* **deps:** update all non-major dependencies ([8233a98](https://github.com/wetransform/gha-workflows/commit/8233a9870241fd5a08e0982050ea1f26adc7e23b))
* **deps:** update all non-major dependencies ([8214c99](https://github.com/wetransform/gha-workflows/commit/8214c99ff151cfdcd8ec5d8f33e00cb1c403613b))
* **deps:** update dependency cyclonedx/cyclonedx-cli to v0.29.2 ([3352bfb](https://github.com/wetransform/gha-workflows/commit/3352bfbddb73b6018d8f911b597d824c2eb4a479))
* **deps:** update github artifact actions ([d9bf1bf](https://github.com/wetransform/gha-workflows/commit/d9bf1bfcab252aed9a1f6c8e25880d61957d8864))
* fix lint errors and apply style conventions ([f6a4407](https://github.com/wetransform/gha-workflows/commit/f6a440777c8a3e8eba018f620eeb81eb93f1c6c2))
* resolve shellcheck issues ([eefd088](https://github.com/wetransform/gha-workflows/commit/eefd088afaa1c307bf22b721024ea7820daecc85))

## [3.8.2](https://github.com/wetransform/gha-workflows/compare/v3.8.1...v3.8.2) (2025-11-24)

### Bug Fixes

* **deps:** update actions/checkout action to v6 ([4ba2efc](https://github.com/wetransform/gha-workflows/commit/4ba2efcce91254df90ec5cce3ab630e5cc975862))
* **deps:** update all non-major dependencies ([89da46d](https://github.com/wetransform/gha-workflows/commit/89da46d5a4c115c09c3a9ac14df07033fd65cab9))
* **deps:** update all non-major dependencies ([1af128c](https://github.com/wetransform/gha-workflows/commit/1af128c0a3e2e68804047baae705fe6c38b6d311))
* **deps:** update cycjimmy/semantic-release-action action to v6 ([7292370](https://github.com/wetransform/gha-workflows/commit/7292370f023fd8480dea1f29e48e65302cbe5783))

## [3.8.1](https://github.com/wetransform/gha-workflows/compare/v3.8.0...v3.8.1) (2025-11-10)

### Bug Fixes

* **deps:** update all non-major dependencies ([befeb57](https://github.com/wetransform/gha-workflows/commit/befeb57973197f9f237d36810f48cf848820306e))
* **deps:** update all non-major dependencies ([e1fa87c](https://github.com/wetransform/gha-workflows/commit/e1fa87c831230b6a6125102684cf288a7018a778))
* **deps:** update github artifact actions ([ceba342](https://github.com/wetransform/gha-workflows/commit/ceba34281a7efa99ff1f6f241c5aadbbc8730d12))

## [3.8.0](https://github.com/wetransform/gha-workflows/compare/v3.7.0...v3.8.0) (2025-10-20)

### Features

* **mise:** add support for custom test report locations ([c494805](https://github.com/wetransform/gha-workflows/commit/c4948054aed9f668360e4ba37654e653eee05eec))
* **mise:** support npm project that resides in subfolder ([399fb2b](https://github.com/wetransform/gha-workflows/commit/399fb2bcc6619678d01575da5d72fb4f7dc58e47))
* **mise:** support using a Docker bake configuration ([328745c](https://github.com/wetransform/gha-workflows/commit/328745c85496900f364150482a17b01595e40ae5))

### Bug Fixes

* **deps:** update actions/cache action to v4.3.0 ([e21e7cc](https://github.com/wetransform/gha-workflows/commit/e21e7cc7e5077d807157d13717200a2760c696fd))
* **deps:** update actions/setup-node action to v6 ([51c44bc](https://github.com/wetransform/gha-workflows/commit/51c44bc0286f382cd4dfbe39e6017f1897fddffe))
* **deps:** update all non-major dependencies ([2004017](https://github.com/wetransform/gha-workflows/commit/2004017ee190183b79356e1a92039c9f14d3e80e))
* **deps:** update all non-major dependencies ([2654e0a](https://github.com/wetransform/gha-workflows/commit/2654e0a451a3503a8c8de4ec9bd28d19fd27be1e))
* **deps:** update dependency semantic-release to v25 ([6cf742a](https://github.com/wetransform/gha-workflows/commit/6cf742a19321ed2adfd8275d98573206f6bd18b5))
* **deps:** update gradle/actions action to v5 ([485b14f](https://github.com/wetransform/gha-workflows/commit/485b14f3474bd88f170fec678f4cf71a2ac4bd25))
* **deps:** update jdx/mise-action action to v3.3.0 ([151ce9f](https://github.com/wetransform/gha-workflows/commit/151ce9f6cf3c71975df4775d01a8e17b5d9ca400))
* **deps:** update jdx/mise-action action to v3.3.1 ([0cd6dcd](https://github.com/wetransform/gha-workflows/commit/0cd6dcd6133a91c9f55a72375fc99c38b4efb21e))
* **deps:** update mikepenz/action-junit-report action to v6 ([208f401](https://github.com/wetransform/gha-workflows/commit/208f4011504cf7867930e2487f7514709f60ae79))

## [3.7.0](https://github.com/wetransform/gha-workflows/compare/v3.6.1...v3.7.0) (2025-09-23)

### Features

* **gradle:** allow projects to configure Java version via mise ([9aaf93c](https://github.com/wetransform/gha-workflows/commit/9aaf93c021456b548d8381022db08f1280a66950))

## [3.6.1](https://github.com/wetransform/gha-workflows/compare/v3.6.0...v3.6.1) (2025-09-22)

### Bug Fixes

* **deps:** update all non-major dependencies ([120cfd1](https://github.com/wetransform/gha-workflows/commit/120cfd1cbc11b581cfa3b2536828acc6b06711a2))

## [3.6.0](https://github.com/wetransform/gha-workflows/compare/v3.5.0...v3.6.0) (2025-09-18)

### Features

* support private submodules ([3630390](https://github.com/wetransform/gha-workflows/commit/36303905c9cacdfe9db8392328d1c9b68783ed88)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)

## [3.5.0](https://github.com/wetransform/gha-workflows/compare/v3.4.5...v3.5.0) (2025-09-18)

### Features

* **mise:** do repository vulnerability scan ([8a8c8bf](https://github.com/wetransform/gha-workflows/commit/8a8c8bfeb79d33c6fbead93093b9d2535db6b39d)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** first version of mise check workflow ([a4a3a52](https://github.com/wetransform/gha-workflows/commit/a4a3a52179b937dbcb20d4e8fd6049e767346637)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** first version of mise publish workflow ([b896a58](https://github.com/wetransform/gha-workflows/commit/b896a585727e456180b06f14bb0018a07f1233d7)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** first version of mise release workflow ([af0a1b0](https://github.com/wetransform/gha-workflows/commit/af0a1b05f86dce19c7d8d13d46bc1a507f4365fd)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** support configuring submodules for checkout ([565bcb2](https://github.com/wetransform/gha-workflows/commit/565bcb202b69816b1e62aa455bf35a6a9debb5d9)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** support GH_PAT env variable if secret is present ([a789064](https://github.com/wetransform/gha-workflows/commit/a78906408875fd83c925f4ceb1b07e13515e3664)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)
* **mise:** support security scan for Docker images ([35dd8a5](https://github.com/wetransform/gha-workflows/commit/35dd8a54b13855de4af85bcaecc10c3ba07e57a6)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)

### Bug Fixes

* **deps:** update actions/cache action to v4 ([c5f75ca](https://github.com/wetransform/gha-workflows/commit/c5f75cadd7a9da468aa6840f4f10726891a4dc99))
* **deps:** update actions/checkout action to v5 ([b3506f3](https://github.com/wetransform/gha-workflows/commit/b3506f39604ec249b0ba4a7f342eba3cac7e03b8))
* **deps:** update actions/create-github-app-token action to v2.1.4 ([e24be71](https://github.com/wetransform/gha-workflows/commit/e24be71dca7eac30346e4133f256d2e3c878cb32))
* **deps:** update actions/create-github-app-token action to v2.1.4 ([1002fcd](https://github.com/wetransform/gha-workflows/commit/1002fcd4405d1123bd055c2b3a4b1478891fbddf))
* **deps:** update cycjimmy/semantic-release-action action to v5 ([93a9961](https://github.com/wetransform/gha-workflows/commit/93a9961c6e9bf967400224089152ae6b1da89a19))
* **deps:** update jdx/mise-action action to v3 ([53c5dfe](https://github.com/wetransform/gha-workflows/commit/53c5dfe9212dd8c446aac384fd0c70cd4d14618c))
* **deps:** update wetransform/gha-gradle-semantic-release action to v2.1.4 ([e7efd53](https://github.com/wetransform/gha-workflows/commit/e7efd5332727c0c0c016acbd806065b07e4d34f1))
* **mise:** fix typo in reference ([adeb57d](https://github.com/wetransform/gha-workflows/commit/adeb57db24f36e5c558ae67514a445893ca15a26)), closes [ING-4956](https://wetransform.atlassian.net/browse/ING-4956)

## [3.4.5](https://github.com/wetransform/gha-workflows/compare/v3.4.4...v3.4.5) (2025-09-12)

### Bug Fixes

* **deps:** update actions/checkout action to v5 ([6f6f569](https://github.com/wetransform/gha-workflows/commit/6f6f569321860b0584358c15060012c5d11bce05))
* **deps:** update actions/download-artifact action to v5 ([0a7d28d](https://github.com/wetransform/gha-workflows/commit/0a7d28dace3e3c8de08407277150da5bdb9db475))
* **deps:** update actions/setup-java action to v5 ([c484f59](https://github.com/wetransform/gha-workflows/commit/c484f59f41b3321d2755107124fa3e6f147db3d7))
* **deps:** update all non-major dependencies ([16cffe6](https://github.com/wetransform/gha-workflows/commit/16cffe69b9ba891cd07aa5ea3fb70cf1a507b988))
* **deps:** update all non-major dependencies ([955543d](https://github.com/wetransform/gha-workflows/commit/955543d62012ad4408ce89d522060f47615e4d32))
* **deps:** update all non-major dependencies ([9294652](https://github.com/wetransform/gha-workflows/commit/929465275707b933a34e833d0818293abb545331))

## [3.4.4](https://github.com/wetransform/gha-workflows/compare/v3.4.3...v3.4.4) (2025-07-25)

### Bug Fixes

* **deps:** update actions/create-github-app-token action to v2 ([b6c8970](https://github.com/wetransform/gha-workflows/commit/b6c8970b9f123e7fde363979cbf2498c9ff19e21))
* **deps:** update actions/create-github-app-token action to v2.0.6 ([9a67cc5](https://github.com/wetransform/gha-workflows/commit/9a67cc5b45c19dea80b4f13c7106fe566bfbf9d2))
* **deps:** update actions/setup-java action to v4.7.1 ([3ebc69b](https://github.com/wetransform/gha-workflows/commit/3ebc69b2a11a84721486d8c64af862aae6a77f40))
* **deps:** update all non-major dependencies ([7bb7b32](https://github.com/wetransform/gha-workflows/commit/7bb7b3283e678709818a34dc46e21323ab62372b))
* **deps:** update all non-major dependencies ([4c85e59](https://github.com/wetransform/gha-workflows/commit/4c85e59d0c2aaf533834ab95264b3b8aa841ff95))
* **deps:** update all non-major dependencies ([a0b2cde](https://github.com/wetransform/gha-workflows/commit/a0b2cdedfe03fd28ae0dfd44449399cacb2a217e))
* **deps:** update all non-major dependencies ([8f80081](https://github.com/wetransform/gha-workflows/commit/8f8008105da2bfbb48f5420adb6d2a6c5441dffe))
* **deps:** update all non-major dependencies ([c527958](https://github.com/wetransform/gha-workflows/commit/c5279586d697b4c6cb3f815259d4b23dff747188))
* **deps:** update all non-major dependencies ([febcc53](https://github.com/wetransform/gha-workflows/commit/febcc53517ef8ed5fc2e37a43ca691e3dbb2d5f8))
* **deps:** update wetransform/gha-gradle-semantic-release action to v2.1.2 ([022e53e](https://github.com/wetransform/gha-workflows/commit/022e53ead2b94ba306b1e19dd5ae18a6fa6ddbf3))
* **deps:** update wetransform/gha-trivy action to v2.3.5 ([d514385](https://github.com/wetransform/gha-workflows/commit/d514385201278927b4e030ad0313cb247f39d7d6))

## [3.4.3](https://github.com/wetransform/gha-workflows/compare/v3.4.2...v3.4.3) (2025-03-25)

### Bug Fixes

* specify and pass on secrets explicitly ([edea881](https://github.com/wetransform/gha-workflows/commit/edea88147a62a5c22da3c4d447c7d2ae1a04bd85))

## [3.4.2](https://github.com/wetransform/gha-workflows/compare/v3.4.1...v3.4.2) (2025-03-24)

### Bug Fixes

* **deps:** update actions/create-github-app-token action to v1.11.1 ([852e666](https://github.com/wetransform/gha-workflows/commit/852e666926a563124f34e7768d64cea57d84503a))
* **deps:** update actions/create-github-app-token action to v1.11.5 ([368af87](https://github.com/wetransform/gha-workflows/commit/368af875bc3bfef12bf60a5fca62a0bb9f2286e1))
* **deps:** update actions/create-github-app-token action to v1.11.6 ([cbe2cea](https://github.com/wetransform/gha-workflows/commit/cbe2cea2499eec3b559e1116ab4f2453e1b74e91))
* **deps:** update actions/upload-artifact action to v4.6.0 ([dd904f9](https://github.com/wetransform/gha-workflows/commit/dd904f9d25dfdfc473b41ada5d8a8583737df7b3))
* **deps:** update all non-major dependencies ([433f5e5](https://github.com/wetransform/gha-workflows/commit/433f5e54299a210f54c16bd40c6b5ec313ba7e81))
* **deps:** update all non-major dependencies ([8e8f1e6](https://github.com/wetransform/gha-workflows/commit/8e8f1e695dcd449d015983af680e02e9838075dd))
* **deps:** update all non-major dependencies ([9e79329](https://github.com/wetransform/gha-workflows/commit/9e79329d1c096874e031b64346220ba483880ab2))
* **deps:** update all non-major dependencies ([61856ff](https://github.com/wetransform/gha-workflows/commit/61856ff3b7cbb0454c1be26caeb8a11e290d743a))
* **deps:** update all non-major dependencies ([c1196ae](https://github.com/wetransform/gha-workflows/commit/c1196aeb8fba682bff7ed0768c30d3c9a08020fb))
* **deps:** update docker/build-push-action action to v6.11.0 ([ed5b02f](https://github.com/wetransform/gha-workflows/commit/ed5b02f3cdc0ccae8ce55735e38fe56725bfab86))
* **deps:** update docker/build-push-action action to v6.13.0 ([0773125](https://github.com/wetransform/gha-workflows/commit/0773125f8fa0c805617387741ff67bf4230df31a))
* **deps:** update docker/login-action action to v3.4.0 ([134722e](https://github.com/wetransform/gha-workflows/commit/134722ed264200017131aeaf4810ce6dbd460c71))
* **deps:** update mikepenz/action-junit-report action to v5.5.0 ([640e4d6](https://github.com/wetransform/gha-workflows/commit/640e4d66422a53e23d0a43337c39c32cf522acb0))

## [3.4.1](https://github.com/wetransform/gha-workflows/compare/v3.4.0...v3.4.1) (2024-12-18)

### Bug Fixes

* **deps:** update all non-major dependencies ([cc875b3](https://github.com/wetransform/gha-workflows/commit/cc875b38e23a055c5e10f0c32ad62937207bc125))
* **deps:** update all non-major dependencies ([4e3713e](https://github.com/wetransform/gha-workflows/commit/4e3713e4fd85f45bcf62e0e4e90cbcb1f87fe617))

## [3.4.0](https://github.com/wetransform/gha-workflows/compare/v3.3.2...v3.4.0) (2024-12-03)

### Features

* support using custom runner based on variable ([2597a86](https://github.com/wetransform/gha-workflows/commit/2597a86d9e7b1d138fa3b00202d311a9e3e686d8))

### Bug Fixes

* **deps:** update all non-major dependencies ([602e4a0](https://github.com/wetransform/gha-workflows/commit/602e4a0db4681f0f50f0d987fe7d549945174902))

## [3.3.2](https://github.com/wetransform/gha-workflows/compare/v3.3.1...v3.3.2) (2024-11-21)

### Bug Fixes

* **gradle-service:** add missing secret declaration ([64f333a](https://github.com/wetransform/gha-workflows/commit/64f333a4911bea175d625911e311238fb9acfe46))

## [3.3.1](https://github.com/wetransform/gha-workflows/compare/v3.3.0...v3.3.1) (2024-11-21)

### Bug Fixes

* **deps:** update all non-major dependencies ([e5bf273](https://github.com/wetransform/gha-workflows/commit/e5bf2738c50e03839500ffa3eead976699741f0d))

## [3.3.0](https://github.com/wetransform/gha-workflows/compare/v3.2.1...v3.3.0) (2024-11-19)

### Features

* **dockerfile:** support passing in custom checkout ref ([6971128](https://github.com/wetransform/gha-workflows/commit/6971128da8796211eb8458263e9d8891267266a1))

## [3.2.1](https://github.com/wetransform/gha-workflows/compare/v3.2.0...v3.2.1) (2024-11-18)

### Bug Fixes

* **deps:** update all non-major dependencies ([85c4f89](https://github.com/wetransform/gha-workflows/commit/85c4f897e25769d9abead1c0bf6435b012e1ab6f))
* **deps:** update mikepenz/action-junit-report action to v5 ([18440a9](https://github.com/wetransform/gha-workflows/commit/18440a997db3e982aa9ced1f2862bffe40d84322))

## [3.2.0](https://github.com/wetransform/gha-workflows/compare/v3.1.1...v3.2.0) (2024-11-16)

### Features

* **gradle:** support private submodules ([b25037a](https://github.com/wetransform/gha-workflows/commit/b25037a5497625456c666b92d0dd80fe6e37df39))

### Bug Fixes

* **deps:** update actions/setup-java action to v4.5.0 ([7d4f56b](https://github.com/wetransform/gha-workflows/commit/7d4f56b37bfc1a5bbad7a48ea7d2c570f66457dd))
* **deps:** update all non-major dependencies ([4b90a85](https://github.com/wetransform/gha-workflows/commit/4b90a85493279c480aa466d7962c383a752fe449))

## [3.1.1](https://github.com/wetransform/gha-workflows/compare/v3.1.0...v3.1.1) (2024-10-24)

### Bug Fixes

* **deps:** update all non-major dependencies ([56654b2](https://github.com/wetransform/gha-workflows/commit/56654b25d1b407f90f7b35072b4cf05c3d9586cc))
* **deps:** update all non-major dependencies ([84f4033](https://github.com/wetransform/gha-workflows/commit/84f40334a23404c6bf8b83daad78d30c1ac62cf2))

## [3.1.0](https://github.com/wetransform/gha-workflows/compare/v3.0.0...v3.1.0) (2024-10-11)

### Features

* **gradle:** login to Docker Hub if credentials are provided ([646fe8e](https://github.com/wetransform/gha-workflows/commit/646fe8eb174bf6b02ad84776113b36c4ff58c8db))

## [3.0.0](https://github.com/wetransform/gha-workflows/compare/v2.5.1...v3.0.0) (2024-10-02)

### ⚠ BREAKING CHANGES

* **gradle-service:** Gradle task configuration for Gradle services now split
across two input variables to separate checks from publishing.

### Features

* **gradle-service:** support semantic release ([721629b](https://github.com/wetransform/gha-workflows/commit/721629bd9239f4ec25c407b9960d0855a268a293))

### Bug Fixes

* **deps:** update docker/build-push-action action to v6.8.0 ([d69c9d7](https://github.com/wetransform/gha-workflows/commit/d69c9d7e0c9c3cd53da94033635959a7c4b0e283))
* **deps:** update docker/build-push-action action to v6.9.0 ([ac3db1a](https://github.com/wetransform/gha-workflows/commit/ac3db1aacec428a72efe71bbe074594d04555546))

## [2.5.1](https://github.com/wetransform/gha-workflows/compare/v2.5.0...v2.5.1) (2024-09-26)

### Bug Fixes

* **deps:** update actions/create-github-app-token action to v1.10.4 ([73e877b](https://github.com/wetransform/gha-workflows/commit/73e877b606232f60e3350c5101d54e5f89dc5a1f))
* **deps:** update all non-major dependencies ([07bbc00](https://github.com/wetransform/gha-workflows/commit/07bbc00d01184b087273f62b41686d9d68a0d3fe))
* **deps:** update all non-major dependencies ([2ef3de6](https://github.com/wetransform/gha-workflows/commit/2ef3de66173746db44678c0aaf5be0ce01a4e145))
* **deps:** update all non-major dependencies ([9894f6b](https://github.com/wetransform/gha-workflows/commit/9894f6bd6be411d26e59619fece34d7ee554410c))
* **deps:** update all non-major dependencies ([9106618](https://github.com/wetransform/gha-workflows/commit/9106618de40cb6393b8ebca40c439de3de3c516d))

## [2.5.0](https://github.com/wetransform/gha-workflows/compare/v2.4.0...v2.5.0) (2024-08-21)


### Features

* **gradle-library:** attempt artifact upload also on failure ([52e8930](https://github.com/wetransform/gha-workflows/commit/52e893078117417e81560a2801a38dd903e644c8))
* **gradle-library:** pass on artifact input parameters ([7256ee1](https://github.com/wetransform/gha-workflows/commit/7256ee1b185826f5c5a4fc55e79805085003e5b1))


### Bug Fixes

* **gradle-library:** fix artifact upload condition ([82bde79](https://github.com/wetransform/gha-workflows/commit/82bde79f7971feedd31a3e60a631071e10b2ff08))

## [2.4.0](https://github.com/wetransform/gha-workflows/compare/v2.3.0...v2.4.0) (2024-08-20)


### Features

* **gradle-library:** add outputs related to release ([1c0252b](https://github.com/wetransform/gha-workflows/commit/1c0252b47f7ce9ac7751c20bd8057e87bdbb09b1))
* **gradle-library:** support skipping security scan ([4586a5d](https://github.com/wetransform/gha-workflows/commit/4586a5dbf42262eb8847978c9b6d5800cd22946e))
* **gradle-library:** supported nested subprojects ([be1659a](https://github.com/wetransform/gha-workflows/commit/be1659a730590584117b3623df2a7ffa6191aa30))
* **gradle:** support specifying custom Git ref to check out ([4243206](https://github.com/wetransform/gha-workflows/commit/4243206d49cecde1ff3571b25b66e559363bc6cf))


### Bug Fixes

* **deps:** update all non-major dependencies ([6342262](https://github.com/wetransform/gha-workflows/commit/63422626a96d0a07dfcee283b45e9ffa06161751))
* **deps:** update all non-major dependencies ([03162c8](https://github.com/wetransform/gha-workflows/commit/03162c85d1e5b1623f02af9e007a9ba4f34dcb4b))
* **deps:** update all non-major dependencies ([75cadd9](https://github.com/wetransform/gha-workflows/commit/75cadd96383dbac8992cb04b296946ef32fb0a4e))
* **deps:** update all non-major dependencies ([9ca5947](https://github.com/wetransform/gha-workflows/commit/9ca5947893efdfd33a05872881f81bd7d5076fe3))
* **deps:** update gradle/actions action to v4 ([714271b](https://github.com/wetransform/gha-workflows/commit/714271be278baf135f93ed69e19bcdc252911fb0))

## [2.3.0](https://github.com/wetransform/gha-workflows/compare/v2.2.1...v2.3.0) (2024-06-28)


### Features

* **scan-images:** create combined vulnerability report ([7bb6d66](https://github.com/wetransform/gha-workflows/commit/7bb6d669a338901444964a7e8eb69e0afc4135bc))
* **scan-images:** support logging in to secondary registry ([5c14dfc](https://github.com/wetransform/gha-workflows/commit/5c14dfc561fd9f1d737a51bd439d6e1075066ba0)), closes [ING-4250](https://wetransform.atlassian.net/browse/ING-4250)
* **scan-images:** support passing in environment to use ([5de883d](https://github.com/wetransform/gha-workflows/commit/5de883df75ee761ed24ac19e859b643554f4c3b7))
* **scan-images:** support secondary registry from variable ([e2ca84d](https://github.com/wetransform/gha-workflows/commit/e2ca84d5597123e492230a775de372cf4ba4526f)), closes [ING-4250](https://wetransform.atlassian.net/browse/ING-4250)


### Bug Fixes

* **deps:** update all non-major dependencies ([8db3e0b](https://github.com/wetransform/gha-workflows/commit/8db3e0bd8980a5872a80036c30c2ba747296aa77))
* **scan-images:** disable scanning merged SBOM by default ([378360e](https://github.com/wetransform/gha-workflows/commit/378360e72a4a7feec1054a1463850864aeace8b9))

## [2.2.1](https://github.com/wetransform/gha-workflows/compare/v2.2.0...v2.2.1) (2024-06-21)


### Bug Fixes

* **deps:** update all non-major dependencies ([5bf2a0f](https://github.com/wetransform/gha-workflows/commit/5bf2a0f30fba55c2643b6f0a5a6b448e29212d21))
* **gradle-service:** check out all tags ([8b5c150](https://github.com/wetransform/gha-workflows/commit/8b5c15094e1a033b577a216dc3441b523363c51b))

## [2.2.0](https://github.com/wetransform/gha-workflows/compare/v2.1.0...v2.2.0) (2024-06-20)


### Features

* **deps:** update wetransform/gha-trivy action to v2 ([fffeaac](https://github.com/wetransform/gha-workflows/commit/fffeaac5b4426c4d5b805b7a373d856777a37bb7))
* **scan-images:** include SBOM of scanned images and merge them ([e001ea3](https://github.com/wetransform/gha-workflows/commit/e001ea3da2147b9db42b49d66bd9e8d12c3fd0a7))
* **scan-images:** remove individual SBOM and HTML report artifacts ([f804d9f](https://github.com/wetransform/gha-workflows/commit/f804d9fc88501afeb589097060acedc8a6f2d6b7))


### Bug Fixes

* **deps:** pin jaxxstorm/action-install-gh-release action to 25d5e2d ([7de1fbc](https://github.com/wetransform/gha-workflows/commit/7de1fbccf719c1a6d519d2d720717aa407e6f16f))
* **deps:** update actions/checkout action to v4.1.6 ([2e2eaa7](https://github.com/wetransform/gha-workflows/commit/2e2eaa73785b861f4c0f1c946c8c24461027f38d))
* **deps:** update all non-major dependencies ([7b16a5f](https://github.com/wetransform/gha-workflows/commit/7b16a5f20b20a0867b9f6e2b659ded7991ce6dec))
* **deps:** update all non-major dependencies ([4345049](https://github.com/wetransform/gha-workflows/commit/4345049c27f65e948b85b6d17bfa31ba38861c77))
* **deps:** update all non-major dependencies ([7af9039](https://github.com/wetransform/gha-workflows/commit/7af90394a934c92458945ad5f623e75640adf944))
* **deps:** update docker/build-push-action action to v5.4.0 ([15e42be](https://github.com/wetransform/gha-workflows/commit/15e42be328c667d85bfb45edbf72ed17bb6a0a1c))
* **deps:** update docker/build-push-action action to v6 ([2622b71](https://github.com/wetransform/gha-workflows/commit/2622b71fc26927526f357d8ed447f27d4b3860db))
* **deps:** update wetransform/gha-gradle-semantic-release action to v2.1.0 ([8caa0d2](https://github.com/wetransform/gha-workflows/commit/8caa0d29f8f8d38f42e2a21ad185cee7a0ee1c83))
* **scan-images:** fix typo ([a9c893a](https://github.com/wetransform/gha-workflows/commit/a9c893aab9f19965c3d280669e3435a160149919))

## [2.1.0](https://github.com/wetransform/gha-workflows/compare/v2.0.4...v2.1.0) (2024-05-07)


### Features

* allow to override Gradle tasks for gradle-service-publish ([2a6fc2e](https://github.com/wetransform/gha-workflows/commit/2a6fc2ee6aeac10bafcb841f1be6f780f2b5dac6))


### Bug Fixes

* **deps:** update actions/create-github-app-token action to v1.10.0 ([ef7e7ff](https://github.com/wetransform/gha-workflows/commit/ef7e7ff0d5f77914d591c783f3dcf854e3c4e204))

## [2.0.4](https://github.com/wetransform/gha-workflows/compare/v2.0.3...v2.0.4) (2024-04-25)


### Bug Fixes

* **deps:** update all non-major dependencies ([715d364](https://github.com/wetransform/gha-workflows/commit/715d364463371b152365ef6f10964b48989a0167))
* **deps:** update all non-major dependencies ([a4a9d94](https://github.com/wetransform/gha-workflows/commit/a4a9d948506ccbc3964c7203f78b5e9f298780f2))
* **deps:** update all non-major dependencies ([202e930](https://github.com/wetransform/gha-workflows/commit/202e930625aba73103c109a6162a67d7ef5040e9))
* **gradle-library:** attempt to fix condition for fetch depth ([602fcf2](https://github.com/wetransform/gha-workflows/commit/602fcf2105eeb6647c1abaf3ea34a80565fc629a))
* **gradle-library:** fetch all tags for publishing ([9f9eb56](https://github.com/wetransform/gha-workflows/commit/9f9eb56289dae7409d69a513cef5b1a0c21ebb3c))

## [2.0.3](https://github.com/wetransform/gha-workflows/compare/v2.0.2...v2.0.3) (2024-04-18)


### Bug Fixes

* **deps:** update wetransform/gha-gradle-semantic-release action to v2.0.1 ([0875fc5](https://github.com/wetransform/gha-workflows/commit/0875fc56ea2de593ea3bd201fbd9d14a997206e5))

## [2.0.2](https://github.com/wetransform/gha-workflows/compare/v2.0.1...v2.0.2) (2024-04-17)


### Bug Fixes

* **deps:** update wetransform/gha-gradle-semantic-release action to v2 ([82d4182](https://github.com/wetransform/gha-workflows/commit/82d41826cd391ab503383c849c1425ca8e714b1b))

## [2.0.1](https://github.com/wetransform/gha-workflows/compare/v2.0.0...v2.0.1) (2024-04-15)


### Bug Fixes

* only generate release token if required ([52a47bc](https://github.com/wetransform/gha-workflows/commit/52a47bca3b128d737da2acf69d3e9f1bec3c8f95))

## [2.0.0](https://github.com/wetransform/gha-workflows/compare/v1.1.7...v2.0.0) (2024-04-12)


### ⚠ BREAKING CHANGES

* Configuration of Gradle tasks to run now split into two
different inputs.

### Features

* support expecting no tests for Gradle library workflows ([e4266c0](https://github.com/wetransform/gha-workflows/commit/e4266c0dc958efeccebe387e62a2c8ab27a4713e))
* support semantic release for Gradle libraries ([a30e8de](https://github.com/wetransform/gha-workflows/commit/a30e8dee7854867573a1a5b96619cdedb6b55083))


### Bug Fixes

* **deps:** pin dependencies ([4dee22b](https://github.com/wetransform/gha-workflows/commit/4dee22b66d0ab35ff920501f555c04f9b9856c86))
* **deps:** update gradle/actions action to v3.3.0 ([be3b722](https://github.com/wetransform/gha-workflows/commit/be3b722ce961dcc838cc8792f30215202a585015))
* fix incompatibility with semantic-release action ([d2c3be8](https://github.com/wetransform/gha-workflows/commit/d2c3be8ab4e238fda1664c72d566090377203cbc))
* use app token for release ([063ab9e](https://github.com/wetransform/gha-workflows/commit/063ab9e8a502075d5488e8ccdfb9dfdae219d93b))
* use concrete versions for all used actions ([fd56f3b](https://github.com/wetransform/gha-workflows/commit/fd56f3bd438cb805a10f35512d6518daa69bf64b))

## [1.1.7](https://github.com/wetransform/gha-workflows/compare/v1.1.6...v1.1.7) (2024-04-08)


### Bug Fixes

* **deps:** update all non-major dependencies ([6819ce9](https://github.com/wetransform/gha-workflows/commit/6819ce902bfe5697274f687a7eab89723ff1a322))

## [1.1.6](https://github.com/wetransform/gha-workflows/compare/v1.1.5...v1.1.6) (2024-03-24)


### Bug Fixes

* **deps:** update actions/setup-node action to v4.0.2 ([212f385](https://github.com/wetransform/gha-workflows/commit/212f385244784ccf67b68f98bff12e029955c660))

## [1.1.5](https://github.com/wetransform/gha-workflows/compare/v1.1.4...v1.1.5) (2024-03-24)


### Bug Fixes

* **deps:** update actions/upload-artifact action to v4 ([73b6113](https://github.com/wetransform/gha-workflows/commit/73b611379b2bbe5029784fd19a92c1edc7df7956))

## [1.1.4](https://github.com/wetransform/gha-workflows/compare/v1.1.3...v1.1.4) (2024-03-24)


### Bug Fixes

* **deps:** update actions/setup-java action to v4 ([2541900](https://github.com/wetransform/gha-workflows/commit/2541900f7add1e70847bae85f6143af2a720a817))

## [1.1.3](https://github.com/wetransform/gha-workflows/compare/v1.1.2...v1.1.3) (2024-03-24)


### Bug Fixes

* **deps:** update gradle/actions action to v3.1.0 ([8ea6da0](https://github.com/wetransform/gha-workflows/commit/8ea6da0c4bb6daa4bd0080c3d58ba3e3e3d74dfe))

## [1.1.2](https://github.com/wetransform/gha-workflows/compare/v1.1.1...v1.1.2) (2024-03-24)


### Bug Fixes

* **deps:** update mikepenz/action-junit-report action to v4 ([4d67cc2](https://github.com/wetransform/gha-workflows/commit/4d67cc25528aa1c50370725e7bc218f70ee70165))

## [1.1.1](https://github.com/wetransform/gha-workflows/compare/v1.1.0...v1.1.1) (2024-03-24)


### Bug Fixes

* **deps:** update actions/checkout action to v4 ([fac4bf6](https://github.com/wetransform/gha-workflows/commit/fac4bf608378f7e3d294f63fe1ab5371f0d2e46a))

## [1.1.0](https://github.com/wetransform/gha-workflows/compare/v1.0.0...v1.1.0) (2024-03-23)


### Features

* add first version of Play framework workflows ([ae3be41](https://github.com/wetransform/gha-workflows/commit/ae3be414b473969c1727ea48b619bfc449c0a333))
* add shared workflows based on Dockerfiles ([836aae8](https://github.com/wetransform/gha-workflows/commit/836aae8ee064bcf44ffbce2de51f7130010ce236))
* allow specifying custom Gradle tasks for service check ([161be51](https://github.com/wetransform/gha-workflows/commit/161be51606b0bc1fea5efaf366dde3ff86106e82))
* configure failure on test failure for Gradle library ([0aeec1a](https://github.com/wetransform/gha-workflows/commit/0aeec1a62f9edc5b193e521a77df60cef67d57f7))
* first versions of workflows for sbt libraries ([c01a8d2](https://github.com/wetransform/gha-workflows/commit/c01a8d2d36a2ecee3641a35879545564550050f4))
* generate lockfiles for Gradle subprojects ([b841f71](https://github.com/wetransform/gha-workflows/commit/b841f7180f42cb9fcee30a45d550c2dcb55ac706))
* make context for Docker build configurable ([85ac57e](https://github.com/wetransform/gha-workflows/commit/85ac57e239e40b0ea7399f689aa59a49a9d5c44f))
* make DockerHub login optional ([2d2e709](https://github.com/wetransform/gha-workflows/commit/2d2e7091e407a675e81f8e83c69c77b40a941d3a))
* support artifact upload for Gradle library build ([5547d18](https://github.com/wetransform/gha-workflows/commit/5547d18e4c4a20ccf7b93a48d044fdf33a55c287))
* support custom pre-build command in play workflows ([f265b2c](https://github.com/wetransform/gha-workflows/commit/f265b2c33a00307416be2e70191580306b745b63))
* support multi module and custom tasks ([37c8f83](https://github.com/wetransform/gha-workflows/commit/37c8f8320ff3b8a4858b86f841636a7d677d245b))
* support multi module builds for services ([a867ddb](https://github.com/wetransform/gha-workflows/commit/a867ddbb5c5922133bffc7068842ecfbf19f6cfe))
* support scanning multiple images ([46af370](https://github.com/wetransform/gha-workflows/commit/46af37020d5e9b0ce024ce30a27edfde905b60b7))
* support setting for expecting tests in gradle service check ([17c68ad](https://github.com/wetransform/gha-workflows/commit/17c68ad5d19381cf35deff1855424baeb152529f))
* support setting for expecting tests in gradle service publishing ([769b69a](https://github.com/wetransform/gha-workflows/commit/769b69aa83a0e6003625cdab7588d86cc6c8967d))
* suppport passing custom environment variables ([ee341f2](https://github.com/wetransform/gha-workflows/commit/ee341f2b8f03e8d7d70c94d96a7e4e6372ffe138))


### Bug Fixes

* add missing input types ([d98ffce](https://github.com/wetransform/gha-workflows/commit/d98ffce2e5f501c07162a0c36cfafe6aaa842759))
* fix configuration for pushing image ([9b93e03](https://github.com/wetransform/gha-workflows/commit/9b93e030fc1b4a339cacd8be2ff0d8dd5b076677))
* fix reference to wrong base workflow ([d110e2f](https://github.com/wetransform/gha-workflows/commit/d110e2ff0307f9718d2e122075de9320018bb831))
* registry credentials should only be required for pushing ([2b27cd2](https://github.com/wetransform/gha-workflows/commit/2b27cd27af5d08ebf4ec5dd7733229711f948566))
