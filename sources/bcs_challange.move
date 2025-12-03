/// Module: bcs_challange
/// Decodes a BCS payload and emits an event with the decoded contents.
module bcs_challange::bcs_challange;

use sui::bcs;
use sui::event;
use std::string::String;

public struct ChallengeDecoded has copy, drop {
    bool_value: bool,
    u64_value: u64,
    string_value: String,
}

public fun decode_and_emit(payload: vector<u8>) {
    let (bool_value, u64_value, string_value) = decode(payload);

    event::emit(ChallengeDecoded {
        bool_value,
        u64_value,
        string_value,
    });
}

public fun decode(payload: vector<u8>): (bool, u64, String) {
    let mut bcs = bcs::new(payload);

    let bool_value = bcs.peel_bool();
    let u64_value = bcs.peel_u64();
    let string_value = bcs.peel_vec_u8().to_string();

    (bool_value, u64_value, string_value)
}
