### 1. 安装和初始化开发环境

#### 1.1 安装Node.js

首先，确保系统中安装了[Node.js](https://nodejs.org/en/)。可以通过以下命令检查是否安装了Node.js：

```bash
node -v
```

如果没有安装，可以从官网下载并安装。

#### 1.2 安装Hardhat

然后，们需要安装Hardhat。打开终端并创建一个新目录来存放项目文件：

```bash
mkdir MyTokenProject
cd MyTokenProject
```

接下来，初始化Node.js项目并安装Hardhat：

```bash
npm init -y  # 初始化一个npm项目
npm install --save-dev hardhat  # 安装hardhat
```

#### 1.3 创建Hardhat项目

初始化Hardhat项目：

```bash
npx hardhat
```

选择 **Create a basic sample project** 来创建一个基本的样板项目。它会生成一些示例代码和配置文件。

#### 1.4 安装OpenZeppelin合约库

为了让合约继承`ERC20`、`Ownable`等标准，需要安装OpenZeppelin的智能合约库：

```bash
npm install @openzeppelin/contracts
```

### 2. 创建并编写合约

#### 2.1 在`contracts`目录下创建合约文件

在项目的 `contracts` 文件夹下创建一个名为 `MyToken.sol` 的文件，并将前面给出的`MyToken`合约模板代码粘贴进去。

**`contracts/MyToken.sol`**：

```solidity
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
```

### 3. 编写部署脚本

#### 3.1 在 `scripts` 文件夹中创建部署脚本

创建一个部署脚本，比如 `deploy.js`，用于部署智能合约到Ethereum或BSC网络。

**`scripts/deploy.js`**：

```javascript
async function main() {
    const [deployer] = await ethers.getSigners();

    console.log("Deploying contracts with the account:", deployer.address);

    const MyToken = await ethers.getContractFactory("MyToken");
    const myToken = await MyToken.deploy("MyToken", "MTK");

    console.log("MyToken contract deployed to:", myToken.address);
}

// 运行主函数
main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
```

#### 3.2 配置Hardhat网络设置

修改`hardhat.config.js`来配置合适的网络。比如要部署到Rinkeby测试网络，或者BSC主网，可以添加相应的网络配置：

**`hardhat.config.js`**：

```javascript
require("@nomiclabs/hardhat-ethers");
require("dotenv").config();

module.exports = {
  solidity: "0.8.0",
  networks: {
    rinkeby: {
      url: `https://eth-rinkeby.alchemyapi.io/v2/${process.env.ALCHEMY_API_KEY}`,
      accounts: [`0x${process.env.PRIVATE_KEY}`],
    },
    bsc: {
      url: `https://bsc-dataseed1.binance.org:443`,
      accounts: [`0x${process.env.PRIVATE_KEY}`],
    },
  },
};
```

**.env文件**：
为了保护私钥等敏感信息，使用`.env`文件来存储API密钥和钱包私钥。

**`.env`**：

```env
ALCHEMY_API_KEY=your-alchemy-api-key-here
PRIVATE_KEY=your-wallet-private-key-here
```

### 4. 编译合约

在终端中运行以下命令来编译合约：

```bash
npx hardhat compile
```

这将编译`contracts`目录下的所有Solidity合约。

### 5. 部署合约

在终端中运行以下命令来执行部署脚本并部署合约：

```bash
npx hardhat run scripts/deploy.js --network rinkeby  # 如果部署到Rinkeby测试网
npx hardhat run scripts/deploy.js --network bsc      # 如果部署到BSC主网
```

Hardhat会连接到配置的网络，部署合约，并输出合约地址。

### 6. 验证合约

可以在区块链浏览器（如[EtherScan](https://etherscan.io/)或[BSCScan](https://bscscan.com/)）中通过合约地址查看部署的合约。

### 7. 与合约交互

#### 7.1 使用Hardhat与合约交互

可以通过Hardhat的控制台与合约进行交互。运行以下命令进入Hardhat控制台：

```bash
npx hardhat console --network rinkeby  # 进入Rinkeby测试网的控制台
npx hardhat console --network bsc      # 进入BSC主网的控制台
```

然后，可以执行如下代码与合约交互：

```javascript
const [deployer] = await ethers.getSigners();
const MyToken = await ethers.getContractFactory("MyToken");
const myToken = await MyToken.deploy("MyToken", "MTK");
console.log(await myToken.balanceOf(deployer.address));  // 查询部署者的余额
```

### 总结：

1. **准备开发环境**：安装Node.js、Hardhat、OpenZeppelin库。
2. **编写合约**：将ERC20合约代码添加到`contracts`目录中。
3. **编写部署脚本**：在`scripts`目录中添加部署脚本。
4. **配置网络**：在`hardhat.config.js`中配置目标网络的API和私钥。
5. **编译合约**：使用`npx hardhat compile`编译合约。
6. **部署合约**：通过`npx hardhat run`执行部署脚本，将合约部署到目标网络。
7. **与合约交互**：使用Hardhat控制台与部署的合约进行交互。