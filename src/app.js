const express = require('express');

const app = express();

app.get('/health', (_req, res) => res.json({ status: 'ok' }));

app.get('/version', (_req, res) =>
  res.json({ commit: process.env.GIT_SHA || 'dev' })
);

module.exports = app;
