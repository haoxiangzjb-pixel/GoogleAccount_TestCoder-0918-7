// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // 定义一个事件，记录数值变更
    event NumberChanged(uint256 oldValue, uint256 newValue, address changer);

    // 定义一个事件，记录状态变更
    event StatusUpdated(string oldStatus, string newStatus, uint256 timestamp);

    // 定义一个事件，记录数据添加
    event DataAdded(bytes32 indexed key, string value, address addedBy);

    uint256 public number;
    string public status;

    constructor() {
        number = 0;
        status = "Initialized";
    }

    // 函数：更新数值并触发事件
    function updateNumber(uint256 _newNumber) public {
        uint256 oldNumber = number;
        number = _newNumber;
        // 触发NumberChanged事件
        emit NumberChanged(oldNumber, _newNumber, msg.sender);
    }

    // 函数：更新状态并触发事件
    function updateStatus(string memory _newStatus) public {
        string memory oldStatus = status;
        status = _newStatus;
        // 触发StatusUpdated事件
        emit StatusUpdated(oldStatus, _newStatus, block.timestamp);
    }

    // 函数：添加数据并触发事件
    function addData(bytes32 _key, string memory _value) public {
        // 触发DataAdded事件
        emit DataAdded(_key, _value, msg.sender);
    }
}