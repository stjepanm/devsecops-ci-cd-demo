# DevSecOps CI/CD demo
Independent portfolio demonstration using fictional data only.

Extract the archive, create a private GitHub repository, and commit all files including `.github`. Enable Actions and package publishing, then configure main branch protection to require the CI validate check. Change app/config.json in a feature branch and create a pull request. Merge after CI passes. CD also supports Actions > CD > Run workflow on main.

CI runs tests, Ruff, Bandit, Trivy filesystem and image scans, and a container smoke test. CD publishes the scanned image to GHCR and deploys by digest. The default GitHub runner is temporary: it does not host a persistent application. For persistent deployment, use a dedicated private Linux runner with Docker and an isolated deployment directory, change the deploy job runner, and preserve the deployed-image state between runs. Do not run untrusted PRs on that runner. Rollback restores the prior digest when state exists. Optional SonarQube scan requires SONAR_TOKEN and SONAR_HOST_URL; it is not a mandatory CI gate in this version.

This is a reconstructed version, not a byte-identical recovery of the prior archive. Validate all action versions and execute the full GitHub pipeline before relying on it. No federal resources or data are used.


