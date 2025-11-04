// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TeamPhoenixNFT 
{
    string public name;
    string public symbol;
    uint256 public totalSupply;
    uint256 public maxSupply;
    uint256 public mintPrice;
    address public owner;
    bool public paused;

    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);
    event Minted(address indexed to, uint256 indexed tokenId);
    event Withdraw(address indexed to, uint256 amount);
    event Paused(bool isPaused);


































    modifier onlyOwner() 
{
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier whenNotPaused() 
{
        require(!paused, "Contract paused");
        _;
    }

    constructor(
        string memory _name,
        string memory _symbol,
        uint256 _maxSupply,
        uint256 _mintPrice
    ) {
        name = _name;
        symbol = _symbol;
        maxSupply = _maxSupply;
        mintPrice = _mintPrice;
        owner = msg.sender;
        paused = false;
    }

    function balanceOf(address account) public view returns (uint256) 
{
        require(account != address(0), "Zero address");
        return _balances[account];
    }



















    function ownerOf(uint256 tokenId) public view returns (address)
 {
        address tokenOwner = _owners[tokenId];
        require(tokenOwner != address(0), "Invalid token ID");
        return tokenOwner;
    }

    function mint() external payable whenNotPaused 
{
        require(msg.value == mintPrice, "Incorrect ETH sent");
        require(totalSupply < maxSupply, "Max supply reached");

        totalSupply += 1;
        uint256 tokenId = totalSupply;
        _owners[tokenId] = msg.sender;
        _balances[msg.sender] += 1;

        emit Transfer(address(0), msg.sender, tokenId);
        emit Minted(msg.sender, tokenId);
    }

    function transfer(address to, uint256 tokenId) external whenNotPaused 
{
        require(_owners[tokenId] == msg.sender, "Not owner");
        require(to != address(0), "Zero address");

        _balances[msg.sender] -= 1;
        _balances[to] += 1;
        _owners[tokenId] = to;

        emit Transfer(msg.sender, to, tokenId);
    }

    function setPaused(bool _paused) external onlyOwner
{
        paused = _paused;
        emit Paused(_paused);
    }

    function withdraw() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "No funds");
        payable(owner).transfer(balance);
        emit Withdraw(owner, balance);
    }

    receive() external payable {}
}



































