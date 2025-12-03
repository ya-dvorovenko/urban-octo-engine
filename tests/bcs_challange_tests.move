#[test_only]
module bcs_challange::bcs_challange_tests;

use bcs_challange::bcs_challange;
use std::string;

#[test]
fun test_decode_and_emit() {
    let payload = vector[1,4,0,0,0,0,0,0,0,32,67,104,97,108,108,101,110,103,101,32,52,32,67,111,109,112,108,101,116,101,100,32,83,117,99,99,101,102,117,108,108,121];

    let (bool_value, u64_value, string_value) = bcs_challange::decode(payload);

    assert!(bool_value == true, 0);
    assert!(u64_value == 4, 1);
    assert!(string_value == string::utf8(b"Challenge 4 Completed Succefully"), 2);

}
