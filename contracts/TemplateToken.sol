
    // SPDX-License-Identifier: MIT
    pragma solidity ^0.8.0;

    import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
    import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
    import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Mintable.sol";
    import "@openzeppelin/contracts/access/Ownable.sol";

    contract MyToken is ERC20, ERC20Burnable, ERC20Mintable, Ownable {
        // 初始化代币的名称和符号
        constructor(string memory name, string memory symbol) ERC20(name, symbol) {
            // 可选：初始化供应量为 1,000,000 个代币
            _mint(msg.sender, 1000000 * 10 ** decimals());
        }
        // 销毁指定数量的代币
        function burn(uint256 amount) public override onlyOwner {
            super.burn(amount);
        }

        // 铸造新的代币
        function mint(address to, uint256 amount) public onlyOwner {
            _mint(to, amount);
        }

        // 转账代币
        function transfer(address recipient, uint256 amount) public override returns (bool) {
            require(balanceOf(msg.sender) >= amount, "Insufficient balance");
            _transfer(msg.sender, recipient, amount);
            return true;
        }

        // 设置合约的所有者
        function transferOwnership(address newOwner) public onlyOwner {
            _transferOwnership(newOwner);
        }
    }
    