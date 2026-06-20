# Todo List Smart Contract

This project is a minimal Solidity todo contract focused on learning:
- `struct`
- `arrays`
- `msg.sender`

## Contract
- `contracts/TodoList.sol`

## How it works
- A task is stored as a `struct Task { string text; address owner; }`.
- All tasks are kept in a dynamic array: `Task[] public tasks`.
- `addTask(string text)` adds a new task and sets `owner = msg.sender`.
- `removeTask(uint256 index)` removes a task only if `msg.sender` is the task owner.

## Important Solidity concepts
- **struct**: groups related task data (`text`, `owner`) into one type.
- **array**: stores many tasks and grows with `push()`.
- **msg.sender**: identifies who called the function, used for access control.

## Notes on remove logic
The remove function uses **swap-and-pop**:
1. Move the last task into the removed index.
2. Pop the last array element.

This is gas-efficient, but task order can change after deletion.
