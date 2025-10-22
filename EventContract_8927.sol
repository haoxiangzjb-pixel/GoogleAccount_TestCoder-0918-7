// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);
    
    uint public value;
    
    constructor(uint initialValue) {
        value = initialValue;
        emit LogMessage("Contract deployed", block.timestamp);
    }
    
    // 函数更改值并触发事件
    function setValue(uint newValue) public {
        uint oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 转账函数触发Transfer事件
    function transfer(address to, uint amount) public {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
    }
    
    // 记录日志函数
    function logMessage(string memory message) public {
        emit LogMessage(message, block.timestamp);
    }
}