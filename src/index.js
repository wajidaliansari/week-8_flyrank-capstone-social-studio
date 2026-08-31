require('dotenv').config();
const express = require('express');

const app = express();
app.use(express.json());

const PORT = process.env.PORT || 3000;

// Basic GET route to check if server is running in browser
app.get('/', (req, res) => {
    res.send('<h2>Welcome to Social Media Studio API! 🚀</h2>');
});

// API 1: Ingest a new post (POST /posts)
app.post('/posts', (req, res) => {
    const { title, content } = req.body;
    
    // Validation check
    if (!title || !content) {
        return res.status(400).json({ error: "Title and content are required!" });
    }

    // Success response (Database connection will be added later)
    res.status(201).json({
        message: "Post ingested successfully!",
        data: {
            title: title,
            content: content,
            status: "draft"
        }
    });
});

// Start the server
app.listen(PORT, () => {
    console.log(`🚀 Social Media Studio Server is running on http://localhost:${PORT}`);
});