// Conventional Commits. Enforced in CI on pull request titles and commits.
// https://www.conventionalcommits.org/
export default {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'scope-enum': [
      1,
      'always',
      ['api', 'redirect', 'analytics', 'shared', 'web', 'infra', 'deploy', 'ci', 'docs', 'load'],
    ],
    'body-max-line-length': [0],
  },
};
