// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，包含一个地址和一个数值
    event ValueChanged(address indexed sender, uint256 newValue);

    // 定义一个事件，记录转账信息
    event Transfer(address indexed from, address indexed to, uint256 value);

    // 定义一个事件，记录用户注册信息
    event UserRegistered(address indexed user, string name, uint256 timestamp);

    uint256 public value;
    mapping(address => uint256) public balances;

    constructor() {
        value = 0;
    }

    // 函数：设置值并触发事件
    function setValue(uint256 _newValue) public {
        value = _newValue;
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, _newValue);
    }

    // 函数：转账并触发事件
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 函数：注册用户并触发事件
    function registerUser(string memory _name) public {
        // 触发UserRegistered事件
        emit UserRegistered(msg.sender, _name, block.timestamp);
    }

    // 函数：增加余额并触发ValueChanged事件
    function addBalance(uint256 _amount) public {
        balances[msg.sender] += _amount;
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, balances[msg.sender]);
    }
}