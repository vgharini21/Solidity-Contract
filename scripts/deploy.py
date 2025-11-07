from brownie import SimpleStorage , accounts , network , config

def main () :
    
    print (f" Active network : { network . show_active ()}")
    
    # Load private key from brownie - config . yaml
    account = accounts . add ( config ["wallets"]["from_key"])
    print (f" Deploying from : { account . address }")
    
    # Deploy and verify contract
    storage = SimpleStorage . deploy (
    {"from": account },
    publish_source = True
    )
    print (f" Deployed at: { storage . address }")

    # Interact with the contract
    tx = storage . set (42 , {" from ": account })
    tx . wait (1)
    print (f" Stored value : { storage . get ()}")