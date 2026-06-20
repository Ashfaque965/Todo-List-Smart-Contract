// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract TodoList {
    struct Task {
        string text;
        address owner;
    }

    Task[] public tasks;

    function addTask(string calldata text) external {
        tasks.push(Task({text: text, owner: msg.sender}));
    }

    function removeTask(uint256 index) external {
        require(index < tasks.length, "Invalid task index");
        require(tasks[index].owner == msg.sender, "Not task owner");

        tasks[index] = tasks[tasks.length - 1];
        tasks.pop();
    }

    function getTask(uint256 index) external view returns (string memory text, address owner) {
        require(index < tasks.length, "Invalid task index");
        Task storage task = tasks[index];
        return (task.text, task.owner);
    }

    function getTasksCount() external view returns (uint256) {
        return tasks.length;
    }
}
