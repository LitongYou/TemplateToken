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
    