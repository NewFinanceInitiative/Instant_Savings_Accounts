// SPDX-License-Identifier: GPL-3.0

// 01001110 01100101 01110111 01000110 01101001
// 01101110 01100001 01101110 01100011 01100101
// 01001001 01101110 01101001 01110100 01101001
// 01100001 01110100 01101001 01110110 01100101 

import"./Interface_ISA.sol";
import"./SafeMaths.sol";

pragma solidity ^0.8.0; 

contract ISA_EtherBasedOnly_DynamicTime_SetDeposit {

    using SafeMath for uint256;

    uint256 public MIN_DEPOSIT = 0;
    uint256 public MAX_DEPOSIT = 0;

    uint256 public MIN_TIME_LENGTH = 0;
    uint256 public MAX_TIME_LENGTH = 0;
    uint256 public ELASTIC_TIME_RATE = 0;
    uint256 public ELASTIC_TIME_INCREASE_BASE_RATE = 0;
    uint256 public ELASTIC_TIME_DECREASE_BASE_RATE = 0;

    uint256 private _owner;
    uint256 private _balance;

    modifier onlyOwner() {
        require (_owner == msg.sender);
        _;
    }

    modifier depositLimitReached() {
        require (MIN_DEPOSIT <= msg.value &&
                 MAX_DEPOSIT >= msg.value);
        _;
    }

    modifier elasticTimeBoundaries() {

        _;
    }

    constructor (uint256 _min_depo, uint256 _max_depo, uint256 _min_time, uint256 _max_time) payable returns (uint256, uint256, uint256, uint256, uint256, address) {
        MIN_DEPOSIT = _min_depo;
        MAX_DEPOSIT = _max_depo;
        MIN_TIME_LENGTH = _min_time;
        MAX_TIME_LENGTH = _max_time;
        _owner = msg.sender;
        _balance = _balance.add(msg.value);
        return (MIN_DEPOSIT, MAX_DEPOSIT, MIN_TIME_LENGTH, MAX_TIME_LENGTH, _balance, _owner);
    }

    function etherPayment() public depositLimitReached() payable returns (bool, uint256) {
        _balance = _balance.add(msg.value);
        return (true, _balance);
    }

    function etherWithdraw(uint256 _amount) public onlyOwner() elasticTimeBoundaries() returns (bool, uint256) {

    }

    function dynamicLengthTerms() internal returns (bool, uint256) {

    }

    function cease() internal returns (bool success) {
        return (success);
    }

}
