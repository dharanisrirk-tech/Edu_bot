import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';

dotenv.config();

const app = express();
const PORT = process.env.PORT || 8081;

app.use(cors());
app.use(express.json());

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', message: 'EduBot Backend Server is running!' });
});

app.listen(PORT, () => {
  console.log(`🚀 EduBot Backend Server is running on port ${PORT}`);
});
