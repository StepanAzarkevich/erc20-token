// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract MyToken {
    string public name = "Kevich";
    string public symbol = "KEV";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    address public owner;
    
    
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    constructor() {
        owner = msg.sender;
        totalSupply = 1000000 * 10**decimals;
        balanceOf[msg.sender] = totalSupply;
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    modifier onlyOwner(){
        require(msg.sender == owner, "You are not a owner");
        _;
    }

    function transfer(address to, uint amount) public returns(bool){
        require( to != address(0), "Incorrect address");
        require(amount <= balanceOf[msg.sender], "Insufficient funds");

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        emit Transfer(msg.sender,to, amount);

        return true;
    }

    function approve(address spender, uint256 amount) public returns(bool){
        require( spender != address(0), "Incorrect address");
        allowance[msg.sender][spender] = amount;

        emit Approval(msg.sender,spender, amount);

        return true;
    }
    
    function transferFrom(address from, address to, uint amount)public returns(bool){
        require(balanceOf[from] >= amount, "Insufficient funds");
        require(allowance[from][msg.sender] >= amount, "Insufficient funds");

        balanceOf[from] -= amount;
        balanceOf[to] += amount;
        allowance[from][msg.sender] -= amount;

        emit Transfer(from, to, amount);

        return true;
    }

    function mint(address to, uint256 amount) external onlyOwner {
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    function burn(uint256 amount) external {
        require(balanceOf[msg.sender] >= amount, "Insufficient funds");
        totalSupply -= amount;
        balanceOf[msg.sender] -= amount;
        emit Transfer(msg.sender, address(0), amount);
    }
    
}