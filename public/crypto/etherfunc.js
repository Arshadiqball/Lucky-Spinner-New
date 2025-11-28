import { ethers } from './ethers-5.1.esm.min.js'

const provider = await new ethers.providers.Web3Provider(window.ethereum, 'any')
const signer = provider.getSigner()

function connectMetamask() {
    if( ethereum.isMetaMask ) {

        if( ethereum.isConnected ) {
            let account = await ethereum.request({ method: 'eth_requestAccounts' });
            let accounts = await ethereum.request({method: 'eth_accounts'})
        }
        else {
            await ethereum.on('connect', (chainId) => {
                console.log({ chainId })
                console.log('Ethereum connected:', ethereum.isConnected())
            })
        }

    }
}