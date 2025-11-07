// SPDX - License - Identifier : MIT
pragma solidity ^0.8.20;

contract SimpleStorage {
    uint256 private value ;
    event ValueChanged ( uint256 newValue , address indexed changedBy );
    function set ( uint256 _value ) external {
    value = _value ;
    emit ValueChanged ( _value , msg . sender );
    }
    function get () external view returns ( uint256 ) {
    return value ;
    }
    }