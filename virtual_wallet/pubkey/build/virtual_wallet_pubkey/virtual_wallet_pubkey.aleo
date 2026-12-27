import credits.aleo;
program virtual_wallet_pubkey.aleo;

struct TransferAuth:
    network_id as u16;
    program_bytes as [u8; 32u32];
    selector as u8;
    to_bytes as [u8; 32u32];
    amount as u64;
    nonce as u64;
    expiry as u32;
    salt as [u8; 32u32];

mapping next_nonce:
    key as u8.public;
    value as u64.public;

closure auth_digest:
    input r0 as u16;
    input r1 as u8;
    input r2 as address;
    input r3 as u64;
    input r4 as u64;
    input r5 as u32;
    input r6 as [u8; 32u32];
    cast aleo14xle67xcugak8zqzz5u8t5hmr6uxasn5957rduazrpl2kaum6c8snglumx into r7 as field;
    serialize.bits.raw r7 (field) into r8 ([boolean; 253u32]);
    cast false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false false into r9 as [boolean; 256u32];
    cast r8[0u32] r8[1u32] r8[2u32] r8[3u32] r8[4u32] r8[5u32] r8[6u32] r8[7u32] r8[8u32] r8[9u32] r8[10u32] r8[11u32] r8[12u32] r8[13u32] r8[14u32] r8[15u32] r8[16u32] r8[17u32] r8[18u32] r8[19u32] r8[20u32] r8[21u32] r8[22u32] r8[23u32] r8[24u32] r8[25u32] r8[26u32] r8[27u32] r8[28u32] r8[29u32] r8[30u32] r8[31u32] r8[32u32] r8[33u32] r8[34u32] r8[35u32] r8[36u32] r8[37u32] r8[38u32] r8[39u32] r8[40u32] r8[41u32] r8[42u32] r8[43u32] r8[44u32] r8[45u32] r8[46u32] r8[47u32] r8[48u32] r8[49u32] r8[50u32] r8[51u32] r8[52u32] r8[53u32] r8[54u32] r8[55u32] r8[56u32] r8[57u32] r8[58u32] r8[59u32] r8[60u32] r8[61u32] r8[62u32] r8[63u32] r8[64u32] r8[65u32] r8[66u32] r8[67u32] r8[68u32] r8[69u32] r8[70u32] r8[71u32] r8[72u32] r8[73u32] r8[74u32] r8[75u32] r8[76u32] r8[77u32] r8[78u32] r8[79u32] r8[80u32] r8[81u32] r8[82u32] r8[83u32] r8[84u32] r8[85u32] r8[86u32] r8[87u32] r8[88u32] r8[89u32] r8[90u32] r8[91u32] r8[92u32] r8[93u32] r8[94u32] r8[95u32] r8[96u32] r8[97u32] r8[98u32] r8[99u32] r8[100u32] r8[101u32] r8[102u32] r8[103u32] r8[104u32] r8[105u32] r8[106u32] r8[107u32] r8[108u32] r8[109u32] r8[110u32] r8[111u32] r8[112u32] r8[113u32] r8[114u32] r8[115u32] r8[116u32] r8[117u32] r8[118u32] r8[119u32] r8[120u32] r8[121u32] r8[122u32] r8[123u32] r8[124u32] r8[125u32] r8[126u32] r8[127u32] r8[128u32] r8[129u32] r8[130u32] r8[131u32] r8[132u32] r8[133u32] r8[134u32] r8[135u32] r8[136u32] r8[137u32] r8[138u32] r8[139u32] r8[140u32] r8[141u32] r8[142u32] r8[143u32] r8[144u32] r8[145u32] r8[146u32] r8[147u32] r8[148u32] r8[149u32] r8[150u32] r8[151u32] r8[152u32] r8[153u32] r8[154u32] r8[155u32] r8[156u32] r8[157u32] r8[158u32] r8[159u32] r8[160u32] r8[161u32] r8[162u32] r8[163u32] r8[164u32] r8[165u32] r8[166u32] r8[167u32] r8[168u32] r8[169u32] r8[170u32] r8[171u32] r8[172u32] r8[173u32] r8[174u32] r8[175u32] r8[176u32] r8[177u32] r8[178u32] r8[179u32] r8[180u32] r8[181u32] r8[182u32] r8[183u32] r8[184u32] r8[185u32] r8[186u32] r8[187u32] r8[188u32] r8[189u32] r8[190u32] r8[191u32] r8[192u32] r8[193u32] r8[194u32] r8[195u32] r8[196u32] r8[197u32] r8[198u32] r8[199u32] r8[200u32] r8[201u32] r8[202u32] r8[203u32] r8[204u32] r8[205u32] r8[206u32] r8[207u32] r8[208u32] r8[209u32] r8[210u32] r8[211u32] r8[212u32] r8[213u32] r8[214u32] r8[215u32] r8[216u32] r8[217u32] r8[218u32] r8[219u32] r8[220u32] r8[221u32] r8[222u32] r8[223u32] r8[224u32] r8[225u32] r8[226u32] r8[227u32] r8[228u32] r8[229u32] r8[230u32] r8[231u32] r8[232u32] r8[233u32] r8[234u32] r8[235u32] r8[236u32] r8[237u32] r8[238u32] r8[239u32] r8[240u32] r8[241u32] r8[242u32] r8[243u32] r8[244u32] r8[245u32] r8[246u32] r8[247u32] r8[248u32] r8[249u32] r8[250u32] r8[251u32] r8[252u32] r9[253u32] r9[254u32] r9[255u32] into r10 as [boolean; 256u32];
    deserialize.bits.raw r10 ([boolean; 256u32]) into r11 ([u8; 32u32]);
    cast r2 into r12 as field;
    serialize.bits.raw r12 (field) into r13 ([boolean; 253u32]);
    cast r13[0u32] r13[1u32] r13[2u32] r13[3u32] r13[4u32] r13[5u32] r13[6u32] r13[7u32] r13[8u32] r13[9u32] r13[10u32] r13[11u32] r13[12u32] r13[13u32] r13[14u32] r13[15u32] r13[16u32] r13[17u32] r13[18u32] r13[19u32] r13[20u32] r13[21u32] r13[22u32] r13[23u32] r13[24u32] r13[25u32] r13[26u32] r13[27u32] r13[28u32] r13[29u32] r13[30u32] r13[31u32] r13[32u32] r13[33u32] r13[34u32] r13[35u32] r13[36u32] r13[37u32] r13[38u32] r13[39u32] r13[40u32] r13[41u32] r13[42u32] r13[43u32] r13[44u32] r13[45u32] r13[46u32] r13[47u32] r13[48u32] r13[49u32] r13[50u32] r13[51u32] r13[52u32] r13[53u32] r13[54u32] r13[55u32] r13[56u32] r13[57u32] r13[58u32] r13[59u32] r13[60u32] r13[61u32] r13[62u32] r13[63u32] r13[64u32] r13[65u32] r13[66u32] r13[67u32] r13[68u32] r13[69u32] r13[70u32] r13[71u32] r13[72u32] r13[73u32] r13[74u32] r13[75u32] r13[76u32] r13[77u32] r13[78u32] r13[79u32] r13[80u32] r13[81u32] r13[82u32] r13[83u32] r13[84u32] r13[85u32] r13[86u32] r13[87u32] r13[88u32] r13[89u32] r13[90u32] r13[91u32] r13[92u32] r13[93u32] r13[94u32] r13[95u32] r13[96u32] r13[97u32] r13[98u32] r13[99u32] r13[100u32] r13[101u32] r13[102u32] r13[103u32] r13[104u32] r13[105u32] r13[106u32] r13[107u32] r13[108u32] r13[109u32] r13[110u32] r13[111u32] r13[112u32] r13[113u32] r13[114u32] r13[115u32] r13[116u32] r13[117u32] r13[118u32] r13[119u32] r13[120u32] r13[121u32] r13[122u32] r13[123u32] r13[124u32] r13[125u32] r13[126u32] r13[127u32] r13[128u32] r13[129u32] r13[130u32] r13[131u32] r13[132u32] r13[133u32] r13[134u32] r13[135u32] r13[136u32] r13[137u32] r13[138u32] r13[139u32] r13[140u32] r13[141u32] r13[142u32] r13[143u32] r13[144u32] r13[145u32] r13[146u32] r13[147u32] r13[148u32] r13[149u32] r13[150u32] r13[151u32] r13[152u32] r13[153u32] r13[154u32] r13[155u32] r13[156u32] r13[157u32] r13[158u32] r13[159u32] r13[160u32] r13[161u32] r13[162u32] r13[163u32] r13[164u32] r13[165u32] r13[166u32] r13[167u32] r13[168u32] r13[169u32] r13[170u32] r13[171u32] r13[172u32] r13[173u32] r13[174u32] r13[175u32] r13[176u32] r13[177u32] r13[178u32] r13[179u32] r13[180u32] r13[181u32] r13[182u32] r13[183u32] r13[184u32] r13[185u32] r13[186u32] r13[187u32] r13[188u32] r13[189u32] r13[190u32] r13[191u32] r13[192u32] r13[193u32] r13[194u32] r13[195u32] r13[196u32] r13[197u32] r13[198u32] r13[199u32] r13[200u32] r13[201u32] r13[202u32] r13[203u32] r13[204u32] r13[205u32] r13[206u32] r13[207u32] r13[208u32] r13[209u32] r13[210u32] r13[211u32] r13[212u32] r13[213u32] r13[214u32] r13[215u32] r13[216u32] r13[217u32] r13[218u32] r13[219u32] r13[220u32] r13[221u32] r13[222u32] r13[223u32] r13[224u32] r13[225u32] r13[226u32] r13[227u32] r13[228u32] r13[229u32] r13[230u32] r13[231u32] r13[232u32] r13[233u32] r13[234u32] r13[235u32] r13[236u32] r13[237u32] r13[238u32] r13[239u32] r13[240u32] r13[241u32] r13[242u32] r13[243u32] r13[244u32] r13[245u32] r13[246u32] r13[247u32] r13[248u32] r13[249u32] r13[250u32] r13[251u32] r13[252u32] r9[253u32] r9[254u32] r9[255u32] into r14 as [boolean; 256u32];
    deserialize.bits.raw r14 ([boolean; 256u32]) into r15 ([u8; 32u32]);
    cast r0 r11 r1 r15 r3 r4 r5 r6 into r16 as TransferAuth;
    hash.keccak256.native.raw r16 into r17 as [boolean; 256u32];
    deserialize.bits.raw r17 ([boolean; 256u32]) into r18 ([u8; 32u32]);
    output r18 as [u8; 32u32];

function transfer_public:
    input r0 as [u8; 65u32].public;
    input r1 as u16.public;
    input r2 as address.public;
    input r3 as u64.public;
    input r4 as u64.public;
    input r5 as u32.public;
    input r6 as [u8; 32u32].private;
    call auth_digest r1 3u8 r2 r3 r4 r5 r6 into r7;
    call credits.aleo/transfer_public r2 r3 into r8;
    async transfer_public r1 r5 r4 r0 r7 r8 into r9;
    output r9 as virtual_wallet_pubkey.aleo/transfer_public.future;

finalize transfer_public:
    input r0 as u16.public;
    input r1 as u32.public;
    input r2 as u64.public;
    input r3 as [u8; 65u32].public;
    input r4 as [u8; 32u32].public;
    input r5 as credits.aleo/transfer_public.future;
    assert.eq r0 network.id;
    assert.eq aleo14xle67xcugak8zqzz5u8t5hmr6uxasn5957rduazrpl2kaum6c8snglumx virtual_wallet_pubkey.aleo;
    lt block.height r1 into r6;
    assert.eq r6 true;
    get.or_use next_nonce[0u8] 0u64 into r7;
    assert.eq r2 r7;
    cast 2u8 75u8 194u8 163u8 18u8 101u8 21u8 63u8 7u8 231u8 14u8 11u8 171u8 8u8 114u8 78u8 107u8 133u8 226u8 23u8 248u8 205u8 98u8 140u8 235u8 98u8 151u8 66u8 71u8 187u8 73u8 51u8 130u8 into r8 as [u8; 33u32];
    ecdsa.verify.digest r3 r8 r4 into r9;
    assert.eq r9 true;
    add r7 1u64 into r10;
    set r10 into next_nonce[0u8];
    await r5;

function transfer_public_to_private:
    input r0 as [u8; 65u32].public;
    input r1 as u16.public;
    input r2 as address.private;
    input r3 as u64.private;
    input r4 as u64.public;
    input r5 as u32.public;
    input r6 as [u8; 32u32].private;
    call auth_digest r1 4u8 r2 r3 r4 r5 r6 into r7;
    call credits.aleo/transfer_public_to_private r2 r3 into r8 r9;
    async transfer_public_to_private r1 r5 r4 r0 r7 r9 into r10;
    output r8 as credits.aleo/credits.record;
    output r10 as virtual_wallet_pubkey.aleo/transfer_public_to_private.future;

finalize transfer_public_to_private:
    input r0 as u16.public;
    input r1 as u32.public;
    input r2 as u64.public;
    input r3 as [u8; 65u32].public;
    input r4 as [u8; 32u32].public;
    input r5 as credits.aleo/transfer_public_to_private.future;
    assert.eq r0 network.id;
    assert.eq aleo14xle67xcugak8zqzz5u8t5hmr6uxasn5957rduazrpl2kaum6c8snglumx virtual_wallet_pubkey.aleo;
    lt block.height r1 into r6;
    assert.eq r6 true;
    get.or_use next_nonce[0u8] 0u64 into r7;
    assert.eq r2 r7;
    cast 2u8 75u8 194u8 163u8 18u8 101u8 21u8 63u8 7u8 231u8 14u8 11u8 171u8 8u8 114u8 78u8 107u8 133u8 226u8 23u8 248u8 205u8 98u8 140u8 235u8 98u8 151u8 66u8 71u8 187u8 73u8 51u8 130u8 into r8 as [u8; 33u32];
    ecdsa.verify.digest r3 r8 r4 into r9;
    assert.eq r9 true;
    add r7 1u64 into r10;
    set r10 into next_nonce[0u8];
    await r5;

constructor:
    assert.eq edition 0u16;
