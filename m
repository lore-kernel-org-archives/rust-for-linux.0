Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192609;
	b=tqOSFIGJYJILq1lQl95zArrNCEc5X/CkjSk3UgTn7iA6svcA0EE6306J34k3ix8EejuK
	 tEl5C3TgcVwOji+QlPSf7ME/aDKAc11ABPhMtaWYjbH0+d04a4MeYRVcBe8YEtT1rb5Nb
	 rO6nRq0ZE7SWn1B41ooVDAhn/ALu0NwNM7fRJ6XBPecFIEhV7+dmwTpQS9l4LyTgJJxHY
	 +yk7KjzWBNZMkHG80RhwrEZApc1SPwQc9PRAL7Pc0GqDCdk8OUhJagp3vLH1E2C3H9jlf
	 rY3ZZ7vxA8uU5nbfQ736U+ZuJlhKDw3bKXhq9Qozb1hfvxzOuapNO8UCuNFOKzkTgNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192609;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ERxbkVK1jfhfck3qrSbw7SuAKLwwWF8oedNOY6j2G5g=;
	b=BS+HqEhorCe4kKfLVvDoFadF9pRKBKJ7MA1pCIj1sH27DzLzWDHXJj8S+mxHHDMagwy+
	 ri6QzmpBQMgPjI7xx93k61XBOSm+QEqBfxxHXdTCtcMAL3bsCSQOdnCA6GGj3m5bRtIqQ
	 zt4jN1cawR1f6OQJ5eyqZ0xnJDAdoX9V5s7JZYoV88pQu12H8lGI0qyJeggB8tF6/LeS9
	 pYxzk9i+FgF2mTasod/p2+1MPnc5Pzjb0xP0HoMT/NV7+KTBXf6FEJpR+9SiEKKZV2dCG
	 YdHCkBA+Zq1+Vu17fv48ZPT90CQVmWbO+KXGZISc5VMtg/iWiiycGWAvWp5cv/WK2Tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sdOkKfWw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.33
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011033.outbound.protection.outlook.com [40.93.194.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0111606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 06:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sdOkKfWw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3bgFMcSsxPp6yuCprlZ7GwMcz+TUDLJg6xmMhQu+RFG64owgO8tUYQOeSKEGgpVVhYMNwlrciYbSsrz5r7s7Nj2WnDf/WvRZOh/K+zvgdpthfMFfZzoV1BEcEQNOlsmLlHo1hma/67HPo4uvE7gp5bepb5xVK1dPhdyglJWClbgKVbHQ3Xvl9L4HvcMaiMDYRO2W52kk0HFS6q7y+TtcYrVM4yiXMGbwmbxwMpMz0whiHg0dap7151H/AUk1lbkXwvbfUgv9zdKzqj1ENKrDuir8KUC1RTEXc9d3SWg5pvlFFbR44nXdkRYxDb8p+na5mGnRBA/H/Car+1OrB2ACg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ERxbkVK1jfhfck3qrSbw7SuAKLwwWF8oedNOY6j2G5g=;
 b=JIBU1x5/uP8V3mAV1iMg1Q1iERWm8otiGO+dfFo0M/rzsIB/wTfbx5xGmlh+Zjls8DicOK3EtuFhRbwNGaicLUoFKfo4M/JOnEkLvuLt94aE5ntOkOU1XVIBnNY7orJSKIcyq7gx0/0HEKbrc9TE2Qy04gOx6WYl8/wRsuyltzqYGcsVHXeoJTar7+Qk0GCzyctDYM0VWmkxWJSs3+tHfBpS5sWvNKPtVIlFAI8i1aihQd3PuEs6xFt7QYzPCZFx5v8kz1teXDKaXKbe3RuGDa553Md67POt+83d9nKdFrSG+6WuRR2e9WL098Y4ZHqMbhEFgyXvHtL6AxIQeInSVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ERxbkVK1jfhfck3qrSbw7SuAKLwwWF8oedNOY6j2G5g=;
 b=sdOkKfWwJwZmWaX2PIRhYSsY0RaobEHHWn2RR9F2xEhxmmwoLXwf7hPr7yaiKXl1bob5GlYXx9Pi/9yqM8rrdxv4UShSnpF+wpNkj2JwzudI7dgDxW288Cy9AEetkzx0egSkE/hvphbb3tam7jkUyXijJWCqekeAnYfB25+CPjtJNNjnLsL2CxPFcRq0gO5NKTEotrUOM6qTMFpEoGKkyAdo5XPksxKGpwzCv0gTclUvKb7+xHyfyUXuTWZqyFxXUgUmTPfSIEd12ytCCg02lTtfJltmLswr8OQZY8gOQwTao6H2Bot3J4+f8mFHd1wXchxH6vw6dMvlheJHzVgPJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22)
 by SAAPR12MB370563.namprd12.prod.outlook.com (2603:10b6:802:303::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 06:23:26 +0000
Received: from SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11]) by SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 06:23:26 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:23:23 +0900
Message-Id: <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
Cc: "Boming Kong" <michaelkongboming@gmail.com>,
 <rust-for-linux@vger.kernel.org>, "Yury Norov" <yury.norov@gmail.com>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <driver-core@lists.linux.dev>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
In-Reply-To: <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
X-ClientProxiedBy: TYCP301CA0051.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::16) To SN7PR12MB6862.namprd12.prod.outlook.com
 (2603:10b6:806:265::22)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB6862:EE_|SAAPR12MB370563:EE_
X-MS-Office365-Filtering-Correlation-Id: 533f62c3-7272-46a9-6c40-08df503cc5f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|10070799003|1800799024|366016|23010399003|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|56012099006|10067099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	bCeJsrQ2H/aMvZoFQNsjGJKMchToYkZfItAd9oKRKuFivVJbPXuk9B7AEfQkuwgMf0PtdCVfGVNs+2ZIVW9lmH5c9IXfeMKA2v52WETgQAn/s3dYhavGu7ZdTaSQmbHoNq6nAM54Wu3xfrM2pYxrnAur2d+R1jfoIDFPl7U4Qe3MSUg5aDXgbsRvoVDMVUNvxgKWrBPfTh8DzIXXvSoehkQQwsACk8oBGgoaqjUATiAh5jvxhKa99KXu6GlSmZ6Du5wTWswGTNdphea3+Ji8xDRrwU7qTzt/hFcjQwD3FmPTr8vP+VZS+VpbfOZHRVsQ4+oq9kHraIowsuAcIe5a/FYViKnzMAoURQK5RvENFRRDNzntZhG0952eaNkNLRnqmO4yCQx3HAzRX/wlDPrsrSXBBYZhtbD1rRc7M4rzE7vTmLnVUTRZVb+BMRgS6khlhCOh2RPv2t6VBZPJfPXk+hSRAhY8saGNAS4DhGq9F+oKLWIStjz+05UmtHAsMK7RhcWwjVy+y2k/YY0790ygreUEnTDqRxhntFl98Ppn6XU1lbbvpZYjlrT9hoL1eNwZqfFI9wtl1qCbPZZecJuCvLEKVfMEK8/hZPcDKu0vbiLEGIKv04hqDXI5tAszXpyit8n86Pi2fjdXXo3V0cOKTAWEd+HLHbzAA5puwg/o+yI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB6862.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b2RYTDlnbW5qR3JtYjNSS0tmYzdybG5qdTlzeVptQWh5d2hOS1A5R1NwQUtL?=
 =?utf-8?B?alhUbEZNWU1HalN4dmZQV0ZVaU5saHZBMWVNN1FoOUF4TURCbTdkSUVzY0oz?=
 =?utf-8?B?aDA3Q1ovY1pXZ0hZK2JBWnlxYUowTSt1Qllna1dpSU5vMzdiZHlLWHVaU1hN?=
 =?utf-8?B?R2ZOek93b1lONDV5RUJyRStUY2RMTGphUjl4K3FJdFdYbCtqRmwwbnhKRHM1?=
 =?utf-8?B?ajNGdEY3cWZleCtmZlBFbDFCVXRVVFpSQzcydExYNkZiRStTUmF0Y2RyVTVR?=
 =?utf-8?B?ZmpMV3BoSnpBMjJpaFA1dFdaTFRFZmx0Y2VrY3E1RWZENzNMcjZkK1FmQ2hF?=
 =?utf-8?B?MVQ1bHlzSjB3QjY5Nk5OcHp3eHpZM2p6Nldwd1VjZEtKcUdjRjFJRm95a3dK?=
 =?utf-8?B?bnMvQjcvT1BYUWpVckhmWmJOQitya2NqSGxKQ0Z0cXhMb0E0WDduOTIra0c1?=
 =?utf-8?B?a3NIMFdaZFRhTHVnN3lQdzREdEJFK0FmUno5RmpjQ0JuK1o5VTV5aUxHS0c2?=
 =?utf-8?B?clM0VUpqVjQ2bFlzUFdWRUU0V2dyUGJBeXVDS1E4dFpTOGlha0FFenZnNHQ4?=
 =?utf-8?B?MEI5am9MMmxGYlFjY25XOW1QN011YkxSTllXUWkycmF4RmV1QjZVYnJHOERK?=
 =?utf-8?B?OVc1bW5sZGZTK241b3NzNnpuOUgrZllRako3YUtxQ0gxcHF3MkpXWmVTeDZH?=
 =?utf-8?B?alZLVEJ5OEszeVNyTHgxdmhsV2hmRk9tTWl3MDBnUEFYeDdHRGY5NjRIYk5D?=
 =?utf-8?B?V3Q4UHRRWVd1SStFMSt1NHBLVHRlbVdBV0x1dDdYendsYThvQ2xWaWdiS253?=
 =?utf-8?B?akRsZDlkUklRTWx2eFdId1Y1VTJ3V09VOHNJeXE0cGFyZmlESG1MKzF6bFNE?=
 =?utf-8?B?WnR0YS9lSXF2T2lDTUZMT3ZoQU9nQnNCaytOano0dWJUbmQzbG1YZXM5ZlE1?=
 =?utf-8?B?TGIwcjkrOExvTENMVnV5aFRLNllRMXdaQk5CM1A5Z04zVTV3dHBMWXM0VHFt?=
 =?utf-8?B?R0JjUm8yVkxORFQxQXZNOWVSQjRzWTdzNWdmMDZpOUx3M1dsRGxRSkxBR0tq?=
 =?utf-8?B?MEF5K1YySTJHT0xwZnhBMzlnY0RsRWdCK1BDNUNoM1dMMTBRZXh1dXErTGkv?=
 =?utf-8?B?Skd0anAzaXZrK3g1VzJFU0ltdDYvTkhnaitlWng3R2dHdXVGbWU0ZWxzU3gw?=
 =?utf-8?B?czZqN0VCYW8wVzFhZGRoTE9yZkptcytUSVBTVHVYRmVRUVNUSUlPMjF6ZHFL?=
 =?utf-8?B?SHZKN0oxMys1SXRLQ3VwRG8yUVMvNGM3OE9mS1BlZzdyZTFGVlVXOGlOVmJH?=
 =?utf-8?B?N1Vhd1E1QUFIVmZTemRMeVhmRS9FWEs5YmtXVmwxK1dMRlJ1MjJ2UFNUNG55?=
 =?utf-8?B?UjJDaElPeCt1MnlCZGdkQzd4ZXQ0S3lSN2JjQ3dHS1BqNFVwMHpkYmZJenVn?=
 =?utf-8?B?RDZBWXV4RG5Ha0o5cldVcWdqdGtwMlZnU2V2MndudzUvTkxWdDMrYUs2YWQr?=
 =?utf-8?B?M2NxMitaMm5ZQmlOUlBlUzlqc1FSUE9JaThLeEs3NHpReXVBb0xNTHhMRy9U?=
 =?utf-8?B?Um5EYUhNcWpXR3cxVmxxVm15RytqU01sbjVzOVBsRk5FWmJ2YitlNXpYMnhL?=
 =?utf-8?B?MWQyaUJ1d1dtNnFtbXVlZE9HVk8wZjVqSzR6eWJPdUFPOFRaMnp2dXFTamtX?=
 =?utf-8?B?R01DMURrU0NNb3I2dFM4eGdldFNDbzFQNnVlb1lNYnVNLzlZQTZ4UVlUOGVu?=
 =?utf-8?B?TkhDemlhSXBDNmJSVkVPbGl3QWw1RkQzQkRhYXhzbTFFUkJoKytaVTZPZW5W?=
 =?utf-8?B?SWxjOXRocmtDZjBUbVF3SGx0VmZCM0hLTUxqaDFCQ1g5RHB3YnkwMEI0Rncr?=
 =?utf-8?B?amdMVTQ4bDZqSzBDR0p5QlhrNEdGV014VHJjamErK1BUUEkrQVQvOWVIUHN5?=
 =?utf-8?B?MHFDdTRza1hKUFZ4VHNVTks0bnJJUGdQSHV5QVBlWkRuWjJoN25pRDBFT1FG?=
 =?utf-8?B?NXpmMWJDRy9Bb05jQ3g1Sk1xaklKaHlIWTRtZXgxalV5NDdvQ0NwNy9WaE1u?=
 =?utf-8?B?VlJINHVFcTQ5bnhlZ0JobjExTi9WdWcvREk0NmdicitreUVjSkJUNm44WDRU?=
 =?utf-8?B?VTgzSm41K3J1UUZzbnU4VjhtbGdRVEZRM0RWVk5xQzJnempBMmwwNzJzaTVQ?=
 =?utf-8?B?bXdIVmgrM3hTYVhhQ1pJU01oaUVobG92ZUpnWVdqZDhHTVdxQ0pkRkRib1NW?=
 =?utf-8?B?a0U1SXljYklCallTRU5lNFUwZStySFdYU0RuRis0YVRsOXNWTlpRKzVvWXha?=
 =?utf-8?B?UVAzejBkbkhpQlYrRUthVitKN0tTR05BZFB0T3k2RWQ2YktrY1pTSzUwYnE4?=
 =?utf-8?Q?W4K75GkTaX3gDoaPpdRzCXIISsQbbXEhFM9taGpb7BBdZ?=
X-MS-Exchange-AntiSpam-MessageData-1: ng27Wheb+C0DWQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 533f62c3-7272-46a9-6c40-08df503cc5f9
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6862.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:23:26.2291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xz6E/hOVGBTRlcn+FmtL/Fx0t7sc9UwlnAJYOuq5eSA2Cv5v+1TrBXP/sjXnV/NSIE3slSM634oselnvnr6cZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB370563

On Mon Nov 30, 2026 at 7:34 PM JST, Miguel Ojeda wrote:
> On Mon, Nov 30, 2026 at 9:14=E2=80=AFAM Boming Kong <michaelkongboming@gm=
ail.com> wrote:
>>
>> I propose adding optional overlap checking to bitfield! and enabling
>> it by default in register!, while keeping it disabled by default in
>> bitfield!
>
> Hmm... Why would we keep it disabled by default for `bitfield!`?
>
> The commit says it is because it is the current behavior, but if the
> check makes sense to have by default to avoid mistakes, then it can be
> changed at the same time.
>
> Alexandre said it is a feature, but how common is overlapping expected
> to be? That is what should drive the decision, I would say.

Overlapping is clearly the exception (currently 0 overlapping register
definitions, and only 2 bitfields) so having a safety mechanism enabled
by default does make sense to me.

Ideally the escape hatch should be per-bitfield rather than for the
entire structure. Also some syntax like `#[overlapping]` would be more
idiomatic. Boming, do you think you could produce a v2 that does this,
and turn the overlap check on by default after updating the couple of
bitfields that need an exception?
