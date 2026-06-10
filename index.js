import express from 'express';

const app = express();

app.get('/', (req, res) => {
  res.json({ message: 'Hello, from a container!',
    service: 'hello-node',
    pod: process.env.POD_NAME || 'unknown',
    time: new Date().toISOString(),
   });
});

app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

app.get('/ready', (req, res) => {
  res.json({ status: 'ready' });
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});