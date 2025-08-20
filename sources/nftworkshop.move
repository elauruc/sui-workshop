/*
/// Module: nftworkshop
module nftworkshop::nftworkshop;
*/

// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions

module nftworkshop::nftworkshop

use std::string;
use sui::url::{Self, Url};

public struct NFT has key, store{
    id: UID,
    name: string::String,
    description: string::String,
    image_url:Url,
}

public entry fun mint(
    name: vector<u8>,
    description: vector<u8>,
    url: vector<u8>,
    ctx: &mut TxContext,
)

{
    let sender: address = ctx.sender();
    let nft: NFT = NFT {
        id: object::new(ctx: ctx),
        name: atring::utf8(bytes: name),
        description: string::utf8(bytes: description),
        image_url: url::new_unsafe_from_bytes(bytes: url),
    };

    transfer::public_transfer(obj: nft, recipient: sender);


}

public entry fun transfer(nft: NFT, recipient: address, _: &mut TxContext){
    transfer::public_transfer(obj: nft, recipient: recipient);
}


