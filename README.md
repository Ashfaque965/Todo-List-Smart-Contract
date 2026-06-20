# 📋 Todo List Smart Contract

A decentralized Todo List application built with **Solidity**, **Ethereum Smart Contracts**, and a simple frontend interface.

This project demonstrates fundamental blockchain development concepts including:

* Smart Contract Development
* Solidity Programming
* Ethereum Transactions
* Structs
* Dynamic Arrays
* Access Control
* msg.sender
* Gas Optimization Techniques
* Frontend & Smart Contract Integration

---

# 🚀 Project Overview

Traditional todo list applications store data on centralized servers.

This project stores todo tasks directly on the blockchain using a Solidity smart contract.

Each task:

* Has a task description
* Stores the wallet address of its creator
* Can only be deleted by its owner

This provides:

✅ Transparency

✅ Ownership Verification

✅ Decentralized Data Storage

✅ Blockchain Learning Experience

---

# 🏗 Project Structure

```text
Todo-List-Smart-Contract/
│
├── contracts/
│   └── TodoList.sol
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── app.js
│
├── README.md
│
└── package.json
```

---

# 📂 Smart Contract

Location:

```text
contracts/TodoList.sol
```

The smart contract handles:

* Creating tasks
* Storing tasks
* Managing ownership
* Removing tasks securely

---

# 📜 Smart Contract Code Explanation

## Task Structure

```solidity
struct Task {
    string text;
    address owner;
}
```

A Solidity struct allows multiple related pieces of data to be grouped together.

Each task contains:

| Variable | Type    | Description            |
| -------- | ------- | ---------------------- |
| text     | string  | Task description       |
| owner    | address | Creator wallet address |

Example:

```solidity
Task({
    text: "Learn Solidity",
    owner: 0x123...
});
```

---

# 📦 Task Storage

```solidity
Task[] public tasks;
```

A dynamic array is used to store all tasks.

Benefits:

* Unlimited task creation
* Automatic resizing
* Easy retrieval

Example:

```solidity
tasks.push(newTask);
```

---

# ➕ Adding Tasks

Function:

```solidity
function addTask(string memory _text) public
```

Purpose:

Adds a new task to blockchain storage.

Example:

```solidity
addTask("Build DApp");
```

Process:

1. User submits task
2. msg.sender is captured
3. New Task struct created
4. Task pushed into array

Code Flow:

```solidity
tasks.push(Task({
    text: _text,
    owner: msg.sender
}));
```

---

# ❌ Removing Tasks

Function:

```solidity
function removeTask(uint256 index) public
```

Purpose:

Removes a task from storage.

Security:

Only the creator of a task can delete it.

Example:

```solidity
removeTask(0);
```

---

# 🔒 Ownership Verification

The contract checks:

```solidity
require(
    tasks[index].owner == msg.sender,
    "Not task owner"
);
```

Meaning:

Only the wallet that created the task can remove it.

Example:

User A creates task

```text
Task Owner = User A
```

User B attempts deletion

```text
Transaction Reverted
```

Result:

❌ Access Denied

---

# ⚡ Gas Efficient Deletion

Instead of shifting every array element:

```solidity
for(...)
```

The contract uses:

## Swap and Pop Pattern

Step 1

Move last element to deleted index

```solidity
tasks[index] = tasks[tasks.length - 1];
```

Step 2

Remove last element

```solidity
tasks.pop();
```

Visualization:

Before:

```text
0 -> Learn Solidity
1 -> Build DApp
2 -> Deploy Contract
```

Delete Index 1

Swap:

```text
0 -> Learn Solidity
1 -> Deploy Contract
2 -> Deploy Contract
```

Pop:

```text
0 -> Learn Solidity
1 -> Deploy Contract
```

Advantages:

✅ Less Gas

✅ Faster Execution

✅ Recommended Solidity Pattern

Disadvantage:

⚠ Task order changes

---

# 👨‍💻 Solidity Concepts Used

## 1. Structs

Used to group task information.

```solidity
struct Task
```

---

## 2. Arrays

Used to store multiple tasks.

```solidity
Task[] public tasks;
```

---

## 3. msg.sender

Represents the address calling the contract.

```solidity
msg.sender
```

Example:

```text
0xA12B...
```

Used for:

* Ownership tracking
* Access control
* Authentication

---

## 4. require()

Validates conditions.

```solidity
require(condition, "Error Message");
```

Example:

```solidity
require(
    tasks[index].owner == msg.sender,
    "Not task owner"
);
```

---

## 5. Public Visibility

```solidity
Task[] public tasks;
```

Automatically generates getter functions.

---

## 6. Memory Keyword

```solidity
string memory _text
```

Stores temporary data during execution.

---

# 🔄 Smart Contract Workflow

```text
User
 │
 ▼
Add Task
 │
 ▼
Blockchain Storage
 │
 ▼
Task Created
 │
 ▼
Owner Stored
 │
 ▼
Remove Task Request
 │
 ▼
Ownership Check
 │
 ├── Valid Owner
 │       ▼
 │    Delete Task
 │
 └── Invalid Owner
         ▼
    Transaction Revert
```

---

# 🖥 Frontend

The frontend interacts with the smart contract through:

* MetaMask
* ethers.js / web3.js
* Ethereum RPC

Features:

* Connect Wallet
* Create Task
* View Tasks
* Delete Owned Tasks

---

# 🛠 Installation

## Clone Repository

```bash
git clone https://github.com/Ashfaque965/Todo-List-Smart-Contract.git
```

```bash
cd Todo-List-Smart-Contract
```

---

# Install Dependencies

```bash
npm install
```

---

# Run Frontend

```bash
npm start
```

or

```bash
npm run dev
```

---

# Deploy Smart Contract

Using Remix IDE:

1. Open Remix
2. Upload TodoList.sol
3. Compile Contract
4. Deploy Contract
5. Connect MetaMask
6. Interact with Contract

---

# Example Usage

## Create Task

Input:

```text
Learn Ethereum
```

Transaction:

```solidity
addTask("Learn Ethereum");
```

Output:

```text
Task Added Successfully
```

---

## Delete Task

Input:

```text
Task Index: 0
```

Transaction:

```solidity
removeTask(0);
```

Output:

```text
Task Removed Successfully
```

---

# Security Considerations

Implemented:

✅ Ownership Validation

✅ Access Control

✅ Solidity Require Checks

✅ Gas Efficient Deletion

Future Improvements:

* Task Completion Status
* Task Deadlines
* Task Categories
* Event Emission
* Multi-user Dashboard
* Task Editing
* Pagination
* Role-Based Permissions

---

# Future Enhancements

## Beginner Level

* Mark task complete
* Task count
* Task timestamps

## Intermediate Level

* Edit tasks
* Search tasks
* Filter tasks

## Advanced Level

* IPFS Integration
* DAO Governance
* NFT Achievement System
* Multi-chain Deployment
* zkProof Verification
* AI Task Recommendations

---

# Learning Outcomes

After completing this project, developers will understand:

* Solidity Basics
* Ethereum Smart Contracts
* Structs
* Arrays
* Functions
* Visibility Modifiers
* msg.sender
* Access Control
* Gas Optimization
* Frontend Integration
* Web3 Development

---

# Tech Stack

### Blockchain

* Solidity
* Ethereum

### Frontend

* HTML
* CSS
* JavaScript

### Web3

* MetaMask
* ethers.js

### Development Tools

* Remix IDE
* Hardhat
* Ganache

---

# Contributing

Contributions are welcome.

Steps:

1. Fork Repository
2. Create Feature Branch

```bash
git checkout -b feature-name
```

3. Commit Changes

```bash
git commit -m "Added new feature"
```

4. Push Branch

```bash
git push origin feature-name
```

5. Open Pull Request

---

# License

This project is licensed under the MIT License.

---

# Author

**Ashfaque965**

GitHub:

https://github.com/Ashfaque965

---

# ⭐ Support

If you found this project useful:

⭐ Star the Repository

🍴 Fork the Project

🛠 Contribute New Features

📢 Share with Other Developers

---

## Happy Coding 🚀

Build. Learn. Deploy. Repeat.
