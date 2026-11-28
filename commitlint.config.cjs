module.exports = {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'type-enum': [
      2,
      'always',
      ['feat', 'fix', 'perf', 'docs', 'chore', 'ci', 'refactor', 'test', 'build', 'revert', 'style'],
    ],
  },
};
