// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping para almacenar balances de direcciones
    mapping(address => uint256) public balances;

    // Función para actualizar el balance de una dirección
    function setBalance(address _address, uint256 _balance) public {
        balances[_address] = _balance;
    }

    // Función para obtener el balance de una dirección
    function getBalance(address _address) public view returns (uint256) {
        return balances[_address];
    }
}
