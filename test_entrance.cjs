const { spawn } = require('child_process');
const fs = require('fs');

const chrome = spawn('C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe', [
  '--headless=new',
  '--remote-debugging-port=9241',
  '--use-gl=angle',
  'http://127.0.0.1:5173'
]);

setTimeout(async () => {
  try {
    const res = await fetch('http://127.0.0.1:9241/json');
    const tabs = await res.json();
    const tab = tabs.find(t => t.url.includes('5173'));
    const ws = new WebSocket(tab.webSocketDebuggerUrl);

    ws.onopen = () => {
      setTimeout(() => {
        ws.send(JSON.stringify({
          id: 1,
          method: 'Runtime.evaluate',
          params: {
            expression: 'document.querySelector("canvas").toDataURL("image/png")',
            returnByValue: true
          }
        }));
      }, 3500);
    };

    ws.onmessage = (event) => {
      const msg = JSON.parse(event.data);
      if (msg.id === 1) {
        const val = msg.result?.result?.value || '';
        if (val.length > 1000) {
          fs.writeFileSync('entrance_render.png', Buffer.from(val.replace('data:image/png;base64,', ''), 'base64'));
          console.log('Saved entrance_render.png, size:', fs.statSync('entrance_render.png').size);
        }
        ws.close();
        chrome.kill();
        process.exit(0);
      }
    };
  } catch (err) {
    console.error(err);
    chrome.kill();
    process.exit(1);
  }
}, 2000);

