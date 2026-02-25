function validateRegister() {
    let email = document.getElementById("email").value;
    let password = document.getElementById("password").value;

    if(email == "" || password == "") {
        alert("All fields required");
        return false;
    }
    return true;
}

function validateLogin() {
    let email = document.getElementById("email").value;

    if(email == "") {
        alert("Enter email");
        return false;
    }
    return true;
}