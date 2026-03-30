window.addEventListener("message", function(event) {
    if(event.data.action === "toggle") {
        document.getElementById("menu").style.display = event.data.state ? "block" : "none";
    }

    if(event.data.action === "sound") {
        // Play simple browser beep for now (replace with NUI audio later)
        var audio = new Audio(`https://freesound.org/data/previews/66/66717_931655-lq.mp3`);
        audio.play();
    }
});

function closeMenu() {
    fetch(`https://${GetParentResourceName()}/close`, { method: "POST" });
}

function kick() {
    let id = parseInt(document.getElementById("playerId").value)
    fetch(`https://${GetParentResourceName()}/kickPlayer`, { 
        method: "POST", 
        body: JSON.stringify({ id })
    });
}

function revive() {
    let id = parseInt(document.getElementById("playerId").value)
    fetch(`https://${GetParentResourceName()}/revivePlayer`, { 
        method: "POST", 
        body: JSON.stringify({ id })
    });
}

function bring() {
    let id = parseInt(document.getElementById("playerId").value)
    fetch(`https://${GetParentResourceName()}/bringPlayer`, { 
        method: "POST", 
        body: JSON.stringify({ id })
    });
}

function spawn() {
    let model = document.getElementById("vehicleModel").value
    fetch(`https://${GetParentResourceName()}/spawnVehicle`, { 
        method: "POST", 
        body: JSON.stringify({ model })
    });
}