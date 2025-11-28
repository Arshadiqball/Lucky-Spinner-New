<style>
.load-bg {
    display: inline-block;
    position: fixed;
    width: 80px;
    height: 80px;
    z-index: 9;
    left: 50%;
    top: 50%;
    -webkit-transform: translateX(-50%) translateY(-50%);
    transform: translateX(-50%) translateY(-50%);
}
    .lds-ripple {
      display: inline-block;
      position: relative;
      width: 80px;
      height: 80px;
    }
    .lds-ripple div {
      position: absolute;
      border: 4px solid #fff;
      opacity: 1;
      border-radius: 50%;
      animation: lds-ripple 1s cubic-bezier(0, 0.2, 0.8, 1) infinite;
    }
    .lds-ripple div:nth-child(2) {
      animation-delay: -0.5s;
    }
    @keyframes lds-ripple {
      0% {
        top: 36px;
        left: 36px;
        width: 0;
        height: 0;
        opacity: 1;
      }
      100% {
        top: 0px;
        left: 0px;
        width: 72px;
        height: 72px;
        opacity: 0;
      }
    }
</style>
<div class="load-bg" style="display:none;">
<div class="lds-ripple"><div></div><div></div></div>
</div>
<script>
    function show_loading(option){
        if(option==true){
            $(".load-bg").show();
        }else{
            $(".load-bg").hide();
        }
    }
</script>
<script src="{{asset('')}}crypto/bn.js"></script>
<script src='https://cdn.jsdelivr.net/npm/bignumber.js@9.0.2/bignumber.min.js'></script>
<script> window.isMetamaskConnected = false </script>
<script src="https://cdn.ethers.io/lib/ethers-5.2.umd.min.js"
        type="application/javascript"></script>

<script type="module">

    import { ethers } from  "{{asset('')}}crypto/ethers-5.2.esm.min.js"

    if( typeof window.ethereum !== "undefined") {

        const provider = new ethers.providers.Web3Provider(window.ethereum, 'any')
        const signer = provider.getSigner()

        ethereum.on('connect', (chainId) => {
            window.isMetamaskConnected = true
            console.log({ chainId })
            console.log('Ethereum connected:', ethereum.isConnected())
        })
    }


    async function connectMetamask() {
        
        if( await ethereum.isMetaMask ) {

            if( await ethereum.isConnected ) {

                const provider = new ethers.providers.Web3Provider(window.ethereum, 'any')
                window.eaccount = await ethereum.request({ method: 'eth_requestAccounts' });
                 let accounts = await ethereum.request({method: 'eth_accounts'})
                 console.log(accounts[0]);
                 const balance = await provider.getBalance(accounts[0]);
                 const walletBalance = ethers.utils.formatEther(balance)
                 console.log(walletBalance);
                window.isMetamaskConnected = true
                 $.ajax({
                            type: 'POST',
                            url: "{{ url('meta_mask_login') }}",
                            dataType: "json",
                            data: {
                                email: accounts[0],
                                password:accounts[0],
                                '_token' : '{{csrf_token()}}'
                            },
                            success: function(data) {
                                if (data.status) {
                                    window.location.reload();
                                } else {
                                    alert(data.message, 'Failed', 'error', '');
                                }
                            }
                        });
            }
            else {
                window.eaccount = await ethereum.request({ method: 'eth_requestAccounts' });
                // alert("requestin")
            }

            
        }
        else {
            // alert("no metamask")
        }
    }

    const makeTransactionButton = document.getElementById('btnBuy')
    const sendTransactionButton = document.getElementById('btnEth')
    
    const loginPrompt = document.getElementById('loginPrompt');
    if(loginPrompt){
        loginPrompt.addEventListener("click",async(e)=>{
            await connectMetamask()
        });
    }

    if(sendTransactionButton){
        sendTransactionButton.addEventListener("click", async(e) => {

        //App.loading(true);

        if( typeof window.ethereum !== "undefined") {
            await connectMetamask()
            // alert(window.isMetamaskConnected )

            if(window.isMetamaskConnected ) {
            
                
            }
            else{
                //App.loading(false);
            }
        }
        else {
            
            //App.loading(false);
            if( !window.isMetamaskConnected && typeof window.ethereum === "undefined" ) {

                //alert("Metmask extension not installed")
                  toastr.error('Metamask extension not installed', 'Error');
            }
        }

       
    })
    }
    //make payment
    if(makeTransactionButton){
        makeTransactionButton.addEventListener("click", async(e) => {

        show_loading(true);
        $("#btnBuy").attr("disabled",true);
        $("#btnBuy").text("Processing");

        if( typeof window.ethereum !== "undefined") {
            await connectMetamask()
            // alert(window.isMetamaskConnected )

            if(window.isMetamaskConnected ) {
                
                jQuery.ajax({
                    method: "GET",
                    url: "<?php echo url('/') ?>/receive_payments",
                      processData:true,
                      contentType:false,
                      cache:false,

                    dataType: 'json',
                    data:{
                        property_id : $('[role="property_id"]').val(),
                        type : $('[role="type"]').val(),
                        _token: '{{csrf_token()}}'
                    }

                })
                .done( async ( jsonData ) => {  
                   

                  if(jsonData.status == 1){
                      
                        try{
                          window.totalAmountInEth = jsonData.price.toString();
                          
                       
                            const transactionParameters = {
                                nonce: '0x00', // ignored by MetaMask
                                // gasPrice: '0x09184e72a000', // customizable by user during MetaMask confirmation.
                                // gas: '0x2710', // customizable by user during MetaMask confirmation.
                                to: jsonData.wallet_address, // Required except during contract publications.
                                from: window.eaccount[0], // must match user's active address.
                                value: ethers.utils.hexlify (ethers.utils.parseEther (totalAmountInEth.toString())), // Only required to send ether to the recipient from the initiating external account.
                                chainId: '0x3', // Used to prevent transaction reuse across blockchains. Auto-filled by MetaMask.
                            };
        
                            console.log(transactionParameters)
                            
                            // txHash is a hex string
                            // As with any RPC call, it may throw an error
                            const txHash = await ethereum.request({
                                method: 'eth_sendTransaction',
                                params: [transactionParameters],
                            });
                            console.log(txHash);
                            $("#txHash").val(txHash);
                            
                            $("#buy-form").submit();
                        }catch(err){
                            show_loading(false);
                            console.log(err.message)
                            toastr.error('Payment Failed', 'error');
                            $("#btnBuy").attr("disabled",false);
                            $("#btnBuy").text("Buy Now");
                        }
                  }else{
                      $("#btnBuy").attr("disabled",false);
                      $("#btnBuy").text("Buy Now");
                      show_loading(false);
                      toastr.error(jsonData.message, 'error');
                  }

                    
                    
                    

                });
            
                
                    
            }
            else{
                //App.loading(false);
            }
        }
        else {
            
            //App.loading(false);
            if( !window.isMetamaskConnected && typeof window.ethereum === "undefined" ) {

                 toastr.error('Metamask extension not installed', 'Error');
            }
        }

       
    })
    }
    
    

    

    

</script>