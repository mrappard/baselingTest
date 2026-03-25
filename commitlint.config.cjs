module.exports = {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'header-max-length': [2, 'always', 120],
    'type-enum': [0],
    'subject-empty': [0],
    'type-empty': [0]
  },
  plugins: [
    {
      rules: {
        'jira-ticket-required': (parsed, _when = 'always', value = /^([A-Z][A-Z0-9]+-\d+)(:|\s+#close\s|\s+#comment\s|\s+#time\s)/) => {
          const raw = parsed.raw || '';
          const valid = value.test(raw);
          return [
            valid,
            'commit message must begin with a Jira ticket key, e.g. PROJ-123: message'
          ];
        }
      }
    }
  ],
  rules: {
    'jira-ticket-required': [2, 'always']
  }
};
