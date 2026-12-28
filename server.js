
if (process.env.GETJOBS_LAB_ONLY !== 'yes') {
    throw new Error('Start this snapshot only in its isolated Docker lab.');
}


const express = require('express');

const app = express();
const PORT = Number(process.env.PORT) || 3443;

app.get('/', (req, res) => {
    res.send('Welcome to GetJOBS');
});

app.listen(PORT, process.env.BIND_HOST || '127.0.0.1', () => {
    console.log(`GetJOBS is running on port ${PORT}`);
});
