const express = require('express');
const cors = require('cors');
const crypto = require('crypto');

const app = express();
app.use(cors());           // allows Flutter (different port) to call this
app.use(express.json());   // parses JSON request bodies

// In-memory store (replace with a real DB later)
const items = {};

// Mirrors: GET flutter-prep-6b05a.firebaseio.com/shopping-list.json
app.get('/shopping-list', (req, res) => {
  if (Object.keys(items).length === 0) {
    return res.json(null);    // Firebase returns literal "null" when empty
  }
  res.json(items);
});

// Mirrors: POST flutter-prep-6b05a.firebaseio.com/shopping-list.json
app.post('/shopping-list', (req, res) => {
  const id = crypto.randomUUID();
  items[id] = req.body;         // { name, quantity, category }
  res.status(201).json({ name: id }); // Firebase responds with { name: "<id>" }
});

// Mirrors: DELETE flutter-prep-6b05a.firebaseio.com/shopping-list/<id>.json
app.delete('/shopping-list/:id', (req, res) => {
  delete items[req.params.id];
  res.json(null);
});

app.listen(3000, '0.0.0.0', () => console.log('Server running on http://0.0.0.0:3000'));
