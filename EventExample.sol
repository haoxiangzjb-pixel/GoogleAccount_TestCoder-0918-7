// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(
        address indexed sender,
        uint256 oldValue,
        uint256 newValue,
        string message
    );
    
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue, "Initial value set");
    }
    
    // 修改值并触发事件
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue, "Value updated");
    }
    
    // 转账函数并触发Transfer事件
    function transfer(address to, uint256 amount) public {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
    }
    
    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
}