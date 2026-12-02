module.exports = {
  apps: [
    {
      name: "insightface-server",
      script: "/home/aiserver/LABS/FACE-RECOGNITION/insightface/server/scripts/start_server.sh",
      interpreter: "/bin/bash",
      cwd: "/home/aiserver/LABS/FACE-RECOGNITION/insightface/server",
      autorestart: true,
      watch: false,
      max_restarts: 10,
      restart_delay: 3000,
    },
  ],
};
