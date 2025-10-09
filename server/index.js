// importing modules
const express = require('express');
const http = require('http');
const mongoose = require('mongoose');
require('dotenv').config(); // Load environment variables from .env file

const app = express();
const port = process.env.PORT || 3000;
const server = http.createServer(app);
const io = require('socket.io')(server);
const Room = require('./models/room');

// Middleware
app.use(express.json());

// Get database URI from environment variables
const DB = process.env.MONGO_URI;

// Socket.IO connection handling
io.on('connection', (socket) => {
    console.log('User connected');
    socket.on('createRoom', async ({ nickname }) => {
        console.log(nickname);
        try {
            // room created
            let room = new Room();
            let player = {
                socketID: socket.id,
                nickname,
                playerType: 'X',
            };
            room.players.push(player);
            room.turn = player;
            // player is stored in room
            room = await room.save();
            console.log(room);
            const roomId = room._id.toString();

            socket.join(roomId);
            // tell client room created
            io.to(roomId).emit('createRoomSuccess', room);
        } catch (e) {
            console.log(e);
        }
    });

    socket.on('disconnect', () => {
        console.log('User disconnected');
    });
});

// MongoDB connection
mongoose.connect(DB).then(() => {
    console.log('Database connection successfull!');
}).catch((err) => {
    console.log('Database connection failed:', err);
});

// Start the server
server.listen(port, '0.0.0.0', () => {
    console.log(`Server started and running on port ${port}`);
});