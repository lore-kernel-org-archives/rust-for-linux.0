Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322309;
	b=Fa8aCRl7tiRUtMtf8+e6fdA3LL32J7uV5v+ghuHk5NNt6Ki6I7TUNKdmNBhR4q1qVXwl
	 BoChL+X0Z2FNnlICI1l6EIWqIG6hdnPmB9dQxUEENDerjEctAAIzLtflG6ewd53ExyArN
	 ytse+JSTxpMNzLIiyBW7n0QZxYRhxkq0BeYz5KHPxl5rRsgIlL7vjziGESRznGg8Q1Hdr
	 IozU2QHNz+cSsKZI0BrvDct2Cl8A1uQoetylw71Yv8qA2qnfeQJKlm2lkRyKVyACCRcAt
	 Z5FZRgAujOP/sKm/iqjSAIxxumSR/fdBTh4gVmdup+T2GrGYcZJWcPTHHL+DMutQ/IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322309;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C4SWs4zabdzPgEDYByOvVm10zSsUAWm7gDWlVwpBtSE=;
	b=29TGuUC3IhYndH+tk7U7Cm9ZFZiYwkSLYn6VgeYkkd5qBxtMVLlU2OpM6T2s+PW9dn/L
	 RQ1FTScGJijQfN7KpHmmW2MdLWUIu1yAOc26+npyz5TZVf560kUqIHRjHhPwxmoSI+za3
	 ffz/m1GuEl6W/rzO76o9jr7vuVDnYD5iIDZBp1T45DtN8+fIELAiasI/WoYKn/tPuyCvp
	 G4JCkYL8tRObE5i1xB167DP7ZWt8JZcjUhU7RWaLzvjBmBSqzkfSRx0kwiCZYrouELUhd
	 VgX+CCjfeQFNQeZCB0HKc2u3aupHj5tVrj+wVP1VqIrwgbsAUNaam69oyxqgZpzFc4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=n2igieZc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022130.outbound.protection.outlook.com [52.101.96.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769F9606A322;
	Thu,  3 Dec 2026 18:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=n2igieZc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dU2SGmMEPQJK/NVHYbzU3W27W40DrILV0rrHU8h+ozp0zWH1v+CPrXY+uqcCXZhaneIe4wJYbWVftw74+uPJ5H4smTmEZyJmUa5cpH5lVzfil/JryruXMR6l5e5xT06OIRq19k+J0Nuvlra0XytMzCAmkfwZSSWuCMuligpBA8b9YyBpPv4ChCQSuntqmRdwEdgWgb0MvbpAhB0FcusNFpKhuVHTrbwE9R+9i2i9nu2kY+OulnyXV/ByuUrJp9gh0dwQ3WevIQ9R0zpGmRk2l2GRwh1j5yvc93Hu8eWEVJdiUhCwwZbIEQWa1zB58P6rj91t7AHnsw9TgpY/RKi6rA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C4SWs4zabdzPgEDYByOvVm10zSsUAWm7gDWlVwpBtSE=;
 b=THkkwJTj97GGlZWUXlMUK8bWCsuHS1becLs8Y4rdQrPtfIkPvXTlm8ywiOkHBIQW+iYnPz9ptM+VBZJGZzcpOSmg55WdN9ANiavifI6LjnOUS3qrf3PYNN4d4uRzQQ3QUobPleharW6Zyzf7M7vXfgQVcvtBAWTYm89oDymhqLlO9jTvX6KHkkkbXkUYKynHXhVRqf9T4PGss5PAZyl6XSvjW/ZGyOXNPajoQ44GYgZnx0QdH3XUddNK0qjJNj3ufC1rf4ABhBYDnB9KiWgG7R72Cpn0yRoCUcEyXxeTTGrxAiH060g2x3TYCpfqR3fo2KwiQIhAZIf+yWlJKp+N8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4SWs4zabdzPgEDYByOvVm10zSsUAWm7gDWlVwpBtSE=;
 b=n2igieZcJYZfNtZzwg4XkQFtsVpoPzdAUDCH9nA2EiGhqWX6xtFzfMf22tdNPOlhiOrda/IADRW4H4xPacvnDHQ5Yup72VIX+73temuKFV0bgt+E+H8itOFG5xtyu9RibSAg37oUZaJK13Dip237deMjmI+EQeVQV7g2Y6mTGsk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6909.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:25:03 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:25:02 +0000
From: Gary Guo <gary@garyguo.net>
Subject: [PATCH v3 0/2] rust: const_eval: add `#[const_only]` attribute
Date: Thu, 03 Dec 2026 18:24:41 +0000
Message-Id: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WOzQ6DIBCEX8VwLi0/lkpPfY+mB8RF6QEbQKIxv
 nvBHhovm8xmvplZUQBvIaB7tSIPyQY7uiz4qUJ6UK4HbLusESNMkIY1WCestDK8JqSjQqNs/Hg
 wdt5Dnq+fDlP7Bh0LWRytCoBbr5weystPIV7KwQ7mWAyDDXH0yz4j0RJ0aEwUEyxkrYS8GkNv5
 tErv/TTeHYQUelM7A9JwneIZQgkb6mgHGqij9C2bV/pcQfD/gAAAA==
X-Change-ID: 20260828-cv-acaf3400d16c
To: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796322302; l=2299;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=9sg80AKhpaXjDSQcpFEv5cAv4ZmU0uHnVV8Oyq6PVow=;
 b=RQXyHEEIyRCgefRIrvJfQsbaoG1eMCM6k9C7zlde3d2TIV3wIPtZ9NgoT79rdK8z5vCzaGZJn
 17FEK1ZC46xDmVd1GpyNEEvO6PSRoTEgKwYvdAmgfgD4rwE2DPwdmgn
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P123CA0349.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB6909:EE_
X-MS-Office365-Filtering-Correlation-Id: 90e44a09-c053-413c-b7e6-08df516abf33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|18002099003|921020|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261102130727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	zl6WTKWjrXuXwuZqXWa87XuK9422mxiJDzasdM5lz3E73eTxZN6kN25jOy0BsXJFFk433+Uh327QAcvid2PcHyLczzkC36sWmlTXyPQ2EH5vKYHUuBHh/s5/fo15Re5IwXXK8DylpOtdc1PuvQyDr6nd0TvCiPd/vGKBydBDmNdH1cyTWsLZTTLlADRDFJfyVcRlMa/ommcLqwkGEinRkZVEoZZZ3H9zZDbRCx0D4V2O4bgEvU0mwXtsJjSjQ4n3Nkn3+epK06WmP/oldcoEv4N53/e3kHBtwk+gmAwSc9tnNSW+uI7lSTTx6biJKjU5vQ9/AIT3/aq5iqz4nAxfaXm4hltRT/fmeJRK7japFe2jYQFyqIYQv2ewPDYUa/rI5HPgj1dNtSuZrmjzd+k2BR/8YQ9vkUx9SR+yauBLuNlV4vrwkflWfq7TY0vje/ziP638Wgw0fWNS6NnwATIkYa9+utwJyphk+M9LbucIOuSzfXnVkBET0zoG3Yp2KyzEJBHkmjYAq/ds7UusY9ceTDUVUOm7ckWBjuYMdGM3+P3OA9F8A8dPt6Pp0r9G6AFMcXx3Ra0oflIXIdsgNlh2BvEg1ykqIbiLQ0pIgVo+1DDV1u6DBeiYATxdVPFCjFgp/5J1Tm9SSeQLj3cKVabco61XuJBQfntvYM1U6ROP3MQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(18002099003)(921020)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261102130727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VlFLZEE2QzArVUFJdEFYblBpUUJrQ09NTGpmZVd6cVZyVE9ZNzZxV2pnNVNr?=
 =?utf-8?B?QmphNUxWcnI0UVlQWThTeVVuTUxEb3JiVWRNOC9lS3lHcVVwVnZ3RmRGOVho?=
 =?utf-8?B?RGtPMkNhblpmenNuUDRNWkhVL0xMUHFTdUtjOWYxOGxsaHZGSXBRVUFBT1lr?=
 =?utf-8?B?eFBWTlMxRkh2TkZNbmI4c1BKY3ZzOXRVS3AvS2N5T0h5NW0rbFNkN3dEVFpi?=
 =?utf-8?B?ZGRMR3Vzc3V5UVNEVnFUbzFjcGJuVkQ4eXM0YnAvT1FLT0FJUlczbG1UZlFF?=
 =?utf-8?B?dStvVDJiclpvT2tkTUloeEVacWdjMlNFTHNpd0hGSE52VkZ4OEM0NFo4Zkk4?=
 =?utf-8?B?dDRsbGVnZEpTMzhJcTVwWm9pa3Y1NU03N1k5cFJDeTJ2bzFBdUFJTzNDK0th?=
 =?utf-8?B?aSt6T1ZZSkVDdWN3WlZHYkt2VFlxS2d1RlFyNXNwT2lNS2hFSlpYWmxQdzVt?=
 =?utf-8?B?SFJRK2xLaURtWmpyd2oybEwzNi92M05lSGlGRnRSKzRtczJMbUd6TnhveWU5?=
 =?utf-8?B?WDZ3NGlLWXFTaHR1Yjk5dEREK2tNSkJJUXZySjNWUFhVbUhJY2hjV1BjczZr?=
 =?utf-8?B?MEZYUGs3d0R3VXFCM0Z6cFlCeDVLWWtOSVYzRHNLN3ZuVGlTSHBhN2JDbm9z?=
 =?utf-8?B?cTA2d0J4MGNlcHUwOUhSZFBNQjJVZE9ESzgxWjA5SkJncWRPSDRFK1hWczdw?=
 =?utf-8?B?VHpNL3hoQzJublQvUjlKZ2JUdFlZNlZvNDBYb2FwMDhQbjNqd1ByNndkTVZi?=
 =?utf-8?B?RDhLaS96WHZrUEk5ajNsVlMySzROWTZlVkgzZkxwTnV4bXA1T3B0WHJ6M0NE?=
 =?utf-8?B?OURSazJRakxDNi9MWjcwdm5TcWQ0L0VHSlBsTitheUw3UzVCSHRMUnhWRnNR?=
 =?utf-8?B?QXdITHowWEpJbk5yV1VHZ3RqeEc2T2hIVEh6SExTWlM1cThpdmg3VUE0Q2NH?=
 =?utf-8?B?Z0VqNlJBSUxSaEJPZGxKTWw1NWY2bnZLbzdHL0tkVVF3allmcnBXU3dadk9R?=
 =?utf-8?B?SHJhMkVyUlpVNCt1VzJmZVR1blQ4SWxhMUpiOUVqY2EwS3hrVW04RHp3OHpT?=
 =?utf-8?B?amVZdVQ5enErMzlxMTRHdWpIekNiRkFvc0lzNnZnSFU2Y1duT1NtNW9RdURQ?=
 =?utf-8?B?TUFoZTJ3OHhFVWN6VDhwTXFnS2JJajlDMWZ3N24rVzFhWnVkWkxISHZzSHZv?=
 =?utf-8?B?OU04bnRJajMzQlh5RHkvQ3ExQk1KZXBNY2N3WEkzUElFM2s2M2RZVEtEUW5h?=
 =?utf-8?B?Z1UvRkxCN09QZnlSSTVjdncwN2tsVUJZOXdnY2Y1MjhMcDFPQjNwMjBRVWdw?=
 =?utf-8?B?RVRYbThuYjJrUUZoOVk0Yy9sTURPSHkydG8vN2NTR2JhZUZpOUc3amtuajRi?=
 =?utf-8?B?M3RHajJkLzdzNHVKeGIvcExFRjROOXRjN2V1dkg4QUc4YWMrdmErZkc1S2dX?=
 =?utf-8?B?a2RNQktFL0hVWE9VSWVyNExqcEUrQnB6SnpHYWVNS2tyZjA4MlBDNzdDM2tv?=
 =?utf-8?B?cktOeXN0eWNyN1p2dGljRFZwdnp6Z0svZkVBWGlMQzh4eGN4eENuTkJLVUta?=
 =?utf-8?B?UlZrdmtHNHF1MnFuNkdNZ3lzNFg0OWwzaDJ6UzUwMWYzaEFaa0lqNWhHU3BP?=
 =?utf-8?B?dVdMMzIwMlMwZXFWZ2UyakJRcmI3VVp6SWE1MFg3dGo5dlhnVW4xMk1TNXJS?=
 =?utf-8?B?ZE01MTF1ZlBTdWZEcWxZMllScWw4SFI3MXV5K0xCZ2FQaDR0czFKU3VYVWF6?=
 =?utf-8?B?bERuVGdQcTVoTXorc3puYm9teGJUbGVnNmJVaFBpYXlNU2dBUTlZajJvUi85?=
 =?utf-8?B?QmN4YnFYOEhtZ1MzRVN6Ui9VU2doSktnalF3Vm9yN204Y2RCYlZRaXY3Nzh6?=
 =?utf-8?B?ZTRJaVUvSDRWZ3VVZkhsSlE4NXdJV3kybElJNnBtWm5sQklSUk5vemZuN0pr?=
 =?utf-8?B?a0FTUmNYQWpwcXRLVVl1bnRTN1hWYU5ZWlZCTEwrZ0MyTHNBUndZTGVQTS9X?=
 =?utf-8?B?bFhRQ3h4cmcwbThNTTl5clZVcDIzZU5HeitXQ21MNTQvdmUxWHE2M0RUTlZu?=
 =?utf-8?B?ZDgrQytwMGhKNDNpa2szTlFxY29tRzByakV5bHNsRURFL0Y3Y2dEU2tjVUZy?=
 =?utf-8?B?RkRRbTAxZ2sraUx3ekFWYTlFRGhXN3M0aFo3dzNNalR0NGpteXVBT0g1MGto?=
 =?utf-8?B?N3ZYUEJ2ME5YVUdpUllsVUd5b3BnMzhwRyt6bEllVGE5dzVyeXdMY2hxMG00?=
 =?utf-8?B?UWpZRDZWY3YvR2RjYnZGbGNpcnRWUnZtTWFXRVJpNTRJWTJpTnBJNlIxYkly?=
 =?utf-8?B?TVVLbStRcVFCdGZSTE42STVyaDlYbWM5M2xHTEc1OHQ5QlhKWmRwdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 90e44a09-c053-413c-b7e6-08df516abf33
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:25:02.8343
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TBw5QDYACURY3YkoY8pZTqrzNFTFy3Nb2CMVkCaRongL0PL//xZ0mV0rdteOWptyRxXlm/RA6Jn8upEekHlxaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6909

We have a lot of helper const functions which are intended to be used
during const evaluation only and runtime calls should not be generated. Add
a macro to denote this explicitly.

This is similar to C++'s consteval keyword; however, I did not use
`consteval` as the name of the attribute as it fails to capture that
annotated functions *must only* be used in const evaluation. My preferred
name for this attribute is actually `#[const_eval_only]` but after sampling
people's opinion on the attribute, it was settled that `#[const_only]` is
the name that most people are okay with.

I refactored build_error.rs to const_eval_select.rs to make it generic
enough for any functions that we prefer different behaviour between const
eval and runtime. The rust/Makefile changes are generated by Gemini 4 Neon
and I have validated it.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
Changes in v3:
- Renamed the attribute.
- Dropped `const_call!`, keep `#[const_only]` only.
- Refactored build_error so CONFIG_RUST_BUILD_ASSERT_ALLOW has reasonable
  behaviour for `assert_in_const_eval`.
- Link to v2: https://patch.msgid.link/20260903-cv-v2-0-e93b1613e40c@garyguo.net

Changes in v2:
- Split from `cv!()` alt series, and become a general infra instead.
- Link to v1: https://patch.msgid.link/20260828-cv-v1-0-694a695ff17f@garyguo.net

---
Gary Guo (2):
      rust: generalize `build_error` to `const_eval_select`
      rust: const_eval: add `#[const_only]` attribute

 rust/Makefile                     | 64 ++++++++++++++++++++++++++-------------
 rust/build_error.rs               | 31 -------------------
 rust/const_eval_select.rs         | 44 +++++++++++++++++++++++++++
 rust/exports.c                    |  6 +---
 rust/kernel/build_assert.rs       |  2 +-
 rust/kernel/const_eval.rs         |  9 ++++++
 rust/kernel/device_id.rs          |  4 +++
 rust/kernel/lib.rs                |  1 +
 rust/macros/const_eval.rs         | 24 +++++++++++++++
 rust/macros/lib.rs                | 23 ++++++++++++++
 scripts/generate_rust_analyzer.py |  8 ++---
 11 files changed, 154 insertions(+), 62 deletions(-)
---
base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
change-id: 20260828-cv-acaf3400d16c

Best regards,
--  
Gary Guo <gary@garyguo.net>

