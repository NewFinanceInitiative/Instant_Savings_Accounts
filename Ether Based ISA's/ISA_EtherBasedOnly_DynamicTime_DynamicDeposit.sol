// SPDX-License-Identifier: GPL-3.0

// 01001110 01100101 01110111 01000110 01101001
// 01101110 01100001 01101110 01100011 01100101
// 01001001 01101110 01101001 01110100 01101001
// 01100001 01110100 01101001 01110110 01100101 

import "./Interface_ISA.sol";
import "./SafeMaths.sol";

pragma solidity ^0.8.0; 

contract ISA_EtherBasedOnly_DynamicTime_DynamicDeposit {

    using SafeMath for uint256;

    uint256 public MIN_DEPOSIT = 0;
    uint256 public MAX_DEPOSIT = 0;
    uint256 public ELASTIC_DEPOSIT_RATE = 0;
    uint256 public ELASTIC_DEPOSIT_INCREASE_BASE_RATE = 0;
    uint256 public ELASTIC_DEPOSIT_DECREASE_BASE_RATE = 0;

    uint256 public MIN_TIME_LENGTH = 0;
    uint256 public MAX_TIME_LENGTH = 0;
    uint256 public ELASTIC_TIME_RATE = 0;
    uint256 public ELASTIC_TIME_INCREASE_BASE_RATE = 0;
    uint256 public ELASTIC_TIME_DECREASE_BASE_RATE = 0;

    uint256 private _balance;
    address private _owner;
    address private _withdraws;

    modifier onlyOwner() {
        require (_owner == msg.sender);
        _;
    }

    modifier elasticDepositBoundaries() {
        _;
    }
    
    modifier elasticTimeBoundaries() {
        _;
    }

    constructor (uint256 _min_depo, uint256 _max_depo, uint256 _min_time, uint256 _max_time) payable {
        MIN_DEPOSIT = _min_depo;
        MAX_DEPOSIT = _max_depo;
        MIN_TIME_LENGTH = _min_time;
        MAX_TIME_LENGTH = _max_time;
        _balance = msg.value;
    }

    function EtherPayment() public elasticDepositBoundaries() returns (bool) {

    }

    function EtherWithdraw(uint256 _amount) public onlyOwner() elasticTimeBoundaries() returns (bool, uint256) {
        return (true, _balance);

    }

    function dynamicDepositTerms() internal returns (bool, uint256) {

    }

    function dynamicLengthTerms() internal returns (bool, uint256) {

    }

    function updateWithdrawalHash(address _new_hash) public onlyOwner() returns (bool, address) {
        require (_withdraws != _new_hash);
        _withdraws = _new_hash;
        return (true, _withdraws);
    }

    function cease() internal pure returns (bool) {

    }

}
