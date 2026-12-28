
if (process.env.GETJOBS_LAB_ONLY !== 'yes') {
    throw new Error('Start this snapshot only in its isolated Docker lab.');
}


const express = require('express');
const path = require('path');

const app = express();
const PORT = Number(process.env.PORT) || 3443;

// Serve frontend files

app.use(express.static(
    path.join(__dirname, 'public')
));

// Homepage route

app.get('/', (req, res) => {

    res.sendFile(
        path.join(__dirname, 'public', 'index.html')
    );

});

// Start server

app.listen(PORT, process.env.BIND_HOST || '127.0.0.1', () => {

    console.log(
        `GetJOBS is running at http://localhost:${PORT}`
    );

});
