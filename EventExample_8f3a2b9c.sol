// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户存款
    event Deposit(
        address indexed sender,
        uint256 amount,
        uint256 timestamp
    );
    
    // 定义一个事件，用于记录转账
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 定义一个事件，用于记录状态变更
    event StatusChange(
        string message,
        uint256 newValue
    );
    
    uint256 public status;
    
    // 存款函数，触发Deposit事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        // 触发Deposit事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    // 转账函数，触发Transfer事件
    function transfer(address _to, uint256 _value) public {
        require(_to != address(0), "Invalid address");
        require(_value > 0, "Transfer amount must be greater than 0");
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }
    
    // 更新状态函数，触发StatusChange事件
    function updateStatus(uint256 _newStatus) public {
        status = _newStatus;
        
        // 触发StatusChange事件
        emit StatusChange("Status updated", _newStatus);
    }
    
    // 获取合约余额
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}