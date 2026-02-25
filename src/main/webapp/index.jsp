<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delhi Weather Dashboard</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    margin: 0;
    padding: 20px;
}

h1 {
    text-align: center;
}

.container {
    display: flex;
    gap: 20px;
    justify-content: center;
    flex-wrap: wrap;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    width: 280px;
}

input {
    padding: 8px;
    margin-right: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    padding: 8px 14px;
    border: none;
    border-radius: 6px;
    color: white;
    cursor: pointer;
}

.blue { background: #1976d2; }
.green { background: #2e7d32; }
.purple { background: #6a1b9a; }

#result {
    margin-top: 30px;
    background: white;
    padding: 20px;
    border-radius: 12px;
    max-width: 900px;
    margin-left: auto;
    margin-right: auto;
    white-space: pre-wrap;
    font-family: Consolas;
}
</style>

</head>
<body>

<h1>Delhi Weather Dashboard</h1>

<div class="container">

    <!-- Search by Date -->
    <div class="card">
        <h2>Search by Date</h2>
        <input type="date" id="dateInput">
        <button class="blue" onclick="getByDate()">Get Weather</button>
    </div>

    <!-- Search by Month -->
    <div class="card">
        <h2>Search by Month</h2>
        <input type="number" id="monthInput" min="1" max="12" placeholder="MM">
        <button class="green" onclick="getByMonth()">Get Weather</button>
    </div>

    <!-- Year Stats -->
    <div class="card">
        <h2>Monthly Temperature Stats</h2>
        <input type="number" id="yearInput" placeholder="YYYY">
        <button class="purple" onclick="getStats()">Get Stats</button>
    </div>

</div>

<div id="result">Results will appear here...</div>

<script>

const API_BASE = "http://localhost:8080/WeatherDashboard/api";

function display(data) {
    document.getElementById("result").textContent =
        JSON.stringify(data, null, 2);
}

async function getByDate() {
    const date = document.getElementById("dateInput").value;
    if (!date) {
        alert("Select a date");
        return;
    }

    const response = await fetch(API_BASE + "/weather?date=" + date);
    const data = await response.json();
    display(data);
}

async function getByMonth() {
    const month = document.getElementById("monthInput").value;
    if (!month) {
        alert("Enter month 1–12");
        return;
    }

    const response = await fetch(API_BASE + "/weather?month=" + month);
    const data = await response.json();
    display(data);
}

async function getStats() {
    const year = document.getElementById("yearInput").value;
    if (!year) {
        alert("Enter year");
        return;
    }

    const response = await fetch(API_BASE + "/stats?year=" + year);
    const data = await response.json();
    display(data);
}

</script>

</body>
</html>