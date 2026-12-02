Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170887;
	b=EhBLlismYd3iIoPeWUZPQ5eDc2E6cvZ8qsIRsd+XCLRitXiIEHFkOLRZpMZIgZz1IIQE
	 KVA7vlwKNDm7N4AJhJk3zlmr3xHFqV0/VMur0IMX1x5fOLrko5wogM6Qk+qLaoAyVUw/2
	 WutWBOcDRj9mM9En/2ZR4KJyJ0ig1Q4gj+w9Ie+9vF58ur1XsRg7C8Js3fi/9IgbVD33V
	 a8WP8YP4Asv0/0odoekDrCvQPG14VvtG4p6LCcBiNx98JZJ8isYLHLMROeeQYKsfaFwed
	 lAtXPh/mPvmKtWM74GgPnHIvmPZ4JX+u2KAO6HAbvVQdihXpNUgF0eot9wdZ7cCGLRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170887;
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
	bh=8hulmioixsZGn2GTTl323wZJ8kD7NhHaUMycAee2FBo=;
	b=pF2AsZASrX3oU6flPKytIljII09pf0ridkKql4ibR4Gh5jpSCGR/rt5WvE9LM5GNdOfK
	 g68muZ6f/gbERge057zdpc/PJixE/MBB4pjfG2zTVqMFCnUElmfDJI32SO2tKb+UkoMBM
	 IIxlYBDTrFh+GBCwM9afzhktRfxKKss9eQOJZVmhs4PuW106H0dwM+AbLTbs+JWFSIM9R
	 gv3EDItiOQsmb7ov/mAG0WipxVEiON8o3Orp+i1JNx0Iub7uhP/rludgrabK4Hv9CTkh9
	 VTcmqh8S7d8cucfzf/0G04D5bddzJoi3GLf1QKuWi0J/Zkhdsne8iCuaZBjn4Tnue8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j+fNq0tD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.66
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012066.outbound.protection.outlook.com [40.107.200.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0244606A31A;
	Wed,  2 Dec 2026 00:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0244606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j+fNq0tD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GTmUAWBw1YzfLU0sGGg+EnjYETv8tMM9E0HJpMF3A0ET8e0Z3ITT+TuTVzIT+oODmWLiLV6K5oz8GWTwNiMqQUxdrbY8YHPgnkhtJDAYrACdFjfzFI0jC27N17s8vV1YOrPT4fvtB1jcHNVD9uAYW+uCaLujHvpmX89NLKK5f8YG6JqwKp5cbIxl3/O2z2sd/npgE6jWUP2bF/vdMpRUs6MRLOprMLacBymHh9ecnF17VwGlHahk1DXXHf4MsTAbe7wxAxS2c7CrbJCT/9OrWuYJH/o+9gTCSZbRx5ud2F0CwRxUkUIE3qAldpnmjAImOMPmpKOMQQyStMV+idHMlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8hulmioixsZGn2GTTl323wZJ8kD7NhHaUMycAee2FBo=;
 b=XpyFhTxo+/MmSBg+sn09a6lzPa0FZw1SXkoP8zCIyq0e1Ut3m720JnMfrIkiWqJ1138h6YFE1rfIhJDCkvjTJm71uwKs1VttgeqM8zg9+ivmo+qH55XzrFDZrkRga/evqX3io3VV7xaXn3l1bAEes6TZYveqTQhXrB/5z6wuK2gqshrqalZZ7270CWHOibir3BUEEMwj5Q0hFdNh7V4xw4QfUFzph1ZIP9aHXs67DWxWI3Mn9Xo3tvEb4+BjqaBw88/5U+gkXZNZY+XoN6HdbNDwv3TrvWUfM6HdR7OPVlBKOw5QM1AScnETXoTCiABI231tXDZ8enHgZdDetPyrgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8hulmioixsZGn2GTTl323wZJ8kD7NhHaUMycAee2FBo=;
 b=j+fNq0tDM1DApAmXVaEsqa5BOXbXojRFlnuLZf/jhQOETSy6Lq2sr2OV5N94EC5kc+6OcCr2ihpKJ8MGbxi2VOEodoRNuTaOA18fT5JaHW/RDGeLjxvbqINTnTBmRhMeOnOwktPfN/GwF/gmdi5mzJfnz61P7iTCMfHgFbO7lG+bHmwJ0gblBSpAfaMcm9Pe4XxC4+vVMZdEnB2I3ZaTMeTwMODpylAmNzo7Fj0Broa7o9/uzvIw3N5avD7v3nsmBFW3oum9uTsbhyasbRPgv/BZ2dsqvF4pSZkkhwiEICnbyuO8ir/YXC27+y8KLEnbhwZ9klueBqMfqrbfBfoOJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DSVPR12MB999191.namprd12.prod.outlook.com (2603:10b6:8:496::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 00:21:22 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Wed, 2 Dec 2026
 00:21:22 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 09:21:19 +0900
Message-Id: <DN9TFQTNX1MR.1PSGP4CSESEFF@nvidia.com>
Cc: <a.hindborg@kernel.org>, <airlied@gmail.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>, <yury.norov@gmail.com>
Subject: Re: [PATCH] rust: bitfield: add conversions to Bounded of matching
 width
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Miguel Ojeda" <ojeda@kernel.org>
References: <20261127-bitfield-conversions-v1-1-2f0b127c0857@nvidia.com>
 <20261201211840.12778-1-ojeda@kernel.org>
In-Reply-To: <20261201211840.12778-1-ojeda@kernel.org>
X-ClientProxiedBy: TY4PR01CA0100.jpnprd01.prod.outlook.com
 (2603:1096:405:378::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DSVPR12MB999191:EE_
X-MS-Office365-Filtering-Correlation-Id: f9dcddeb-6ae4-4332-63d3-08df500a318c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|1800799024|366016|376014|7416014|11063799006|4143699003|18002099003|22082099003|261026121527099003|10067099003|56012099006|261028144727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	jusQQRzuMuzyWO52EU/yGaunGWjGi2ZbIxuBk22bMFOgnje8rv8Vx7oxXvv40iWZOU6JesUw8zy0XxvjAADQn0uYKcOdWI0xyxHwCsM/zSCsQ49AvzNSK1EHgZk95vlL8pA6BzZmUEQgRjZEpVMrU4nUNbJNrzONLknB1fWGaMUWIVAeBaNZRh6RELkdYioZ8cRkBMWI+mmCEp6lLD+Xj1SagnZeLNX82Xg4Nf050rGY5lkiApTx9C3OcWmUqQ+nH/6FMBgIZQpH8bCCF6CnP5UK5v40yPuv7aiTKvPxfHKtz3boQo+CYVMidNorV5d6haPsVSb3NiRnsY6I3Q60AhYZxmKb5jo/eI/VVx8mp7e+MJC8A4G9+vVUIZ5y0qLfitpcpO4Bab/nH1TjHr9AwtkFmtBMdZJUSslAhBroYiQ3PaAGEvoZ/wglDDfdv5vtd/0w0U0n68eesMYvKP1riVpfzDOmzMnglVr5WlCl9Sjlh8aNYnWrkZoxemfSGAYOOZk1ulHbpSNq4l06tG1vHu0aPC3ruIMMGPqwzEpbq5inD6GVJNQD719Q7dJ68Ofd5kdCxkrKuVYL3iGVj05jxzpjkdVySjkXZFw7Qun4MrHbW0gDLi97i1wVgbXrBl3sQZ6LiwGnLPY4bOTIErLxAwJRdIAMPcUlPaXhBQJh1HI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cUJyekVZRjRKS1cvT1dyTit3ZDZMTUNXcmQ2MEk4Y2RHQlJJV0Uwd2lZY3ZD?=
 =?utf-8?B?bXcxV1l3T2tGTXhGQWhYMWJ5VFFtalNRSW05VVBCNG4vZmJDeCtFRzU3dW9a?=
 =?utf-8?B?Nk9mSW9EeU82eHV6RTZHbjBXV2k0cVVmVjNTSkFtRm9QclphODlWRFAvWjRy?=
 =?utf-8?B?T3ZjNVpORnM2R29GdWxjdWxtNHJka2ZRZHphakVnRHc1VEtEMElFTDJOMnlj?=
 =?utf-8?B?YXJXaW1iOUZTazM5RUp5dHlzTHV0Nm45a2M5TkZEMTcvUXBGbU55Yzdhanh2?=
 =?utf-8?B?S1FlOGRUNjJ1blVkRWZXcHlsRURrWkpoQ2ZydVRDWGdsOHdjanc3VnVTamFt?=
 =?utf-8?B?U1RoZ2hqWFBiMWRrTFI2SDlrRmFFeS92WitSMHdFNHdxWFZTK1hUbEFXR09S?=
 =?utf-8?B?YWUzNEtXbW0vZkhvWkMyL1dnZHFQak9SNk95MTBVMUtRNStsM0NrOUI3S3Aw?=
 =?utf-8?B?cGREWmNCOWFLOXNQbzVpbXpONWtsL0o5eW5qcmM3VnpOTEt0dmg5QURtdU9u?=
 =?utf-8?B?ajZPc0ZNQmZBbnBaWXl6REw1Y3pBQ291c0lSVlhrd2ZoaWtmbkcyK0xIMkxI?=
 =?utf-8?B?REl3ZThsWEN2Z0hrK1JoYjBEOENtbTVpRUZQclY5ajRhbmZDUGZSMUs2Q0tF?=
 =?utf-8?B?RXVkRXlxZndhdk5HcEE5VTYzaDlVa29mRmtaUkdMN3Evb0prLzZrRE82RmhQ?=
 =?utf-8?B?MDRiWi9MekVQZmx3eklNaitxVHp2V3FIREVRNldUSHZPdEQvdWlFa0hHbnA1?=
 =?utf-8?B?d21iSVBLbTg3MytaQ2NBc2U0QmtQclQvQ3JscGxKeGtOK0lWa1prSjh1Zmpw?=
 =?utf-8?B?czlQdUovR2U4TVpTRkhCSDFsaFVMYXFVbnUyd2xBeEIrL29ndXJvOGpiNmxH?=
 =?utf-8?B?TUJiVVNBT3lQZjV0d2lhdTl0d2JoVXFUakJaMUhJTk04RDNKYzRhZURhVkx2?=
 =?utf-8?B?YWxoQlJ0dS9yWm42emFsTGFvV2hwNlNvRTYvbmI4Znd4MUdnbTFPK0ZDS290?=
 =?utf-8?B?ei9hQzJDV2w1eGF1MFFmUXNrMW9tZ0taMWU1RVpjSGppay9xTVZDQlpER1Zm?=
 =?utf-8?B?S1VPZFk5T1cxaFRPOGdoNGlUc1JYVW5nZnZPL3g5RTB4ZnY1SzhRSkk4dEMv?=
 =?utf-8?B?NUZMYTcyZlorZ3NzZ1V0WldkT2pZMnRrbitXMlBKdGhuazhLZWNhMTNxVEtR?=
 =?utf-8?B?cEJTNTc4dkpxaGpIdk1kMjg5TC93R2JNZzRSYjdHUTNvejRZQzh1RmFZdk1H?=
 =?utf-8?B?ZHJ0Z0lWYVV1dXN4eFpRZC9yNENpQlhVS1IxU01yREhKbG9GWTlMRFdkajE5?=
 =?utf-8?B?TGZqb3pnODJXNWV4TW1SNERVS2F6NW5kYTdQMCtObXZNNWJpUnJjVEkyT1VF?=
 =?utf-8?B?WTZrclZwZnVDT1U2RnBpQ29Sdmg1STBIbmFuT2lFUFNINWZHc2VCS3VZTWlE?=
 =?utf-8?B?ZlVzcTYraDE0a0R4ZUJCZU5IZUNUTzVPT2UvV2ZsRElWNk5pc2lidThuWjdN?=
 =?utf-8?B?bTBIQUx4OHlQWmw1VEo4WnVLWVNBMWlXZ2ZXNWlHSGpQKzFLTWVaSngxNTh2?=
 =?utf-8?B?QTZWdk9QYXRBRFBZNFc3QS91T1RIZnRVajlHOGVueWtWT0VzQzBQZ040RVpZ?=
 =?utf-8?B?aDRnSkxZQi83OTMrUU51Q283bjZXZldFQ0F3eGRNb0J5cHNYbU9xR2N6eHpK?=
 =?utf-8?B?T28waFBabjZxMkhLUkcrM0pvZUFMWUpTZk1sUXQwUERldzhrWFBNZlYwWnVx?=
 =?utf-8?B?UG8wejFRQU5iNWNpa0N3aGNCYkRrVnZhVXgxV1Z4NUZiQkZJVXVrNnpXVEVw?=
 =?utf-8?B?dVdHQjlDc09Xc2I4VjNUcmNibE96STFmQWFtVm94KzJoQTBSU2ZuYlJKaUtH?=
 =?utf-8?B?anVGZk15MUVHVFBQc29ZR3MvNDNGb1AyL2dLOXJlMERZVHNDRFE4ZzFhQU1y?=
 =?utf-8?B?TlAyakZ6VVRwT2VhM3owVWJVNExzdmNRZDg1UFNtT1VMRHBTWEU2YWZnbVdj?=
 =?utf-8?B?YzNlT1NjbTBXM3B2ODNIdWxRQm9OSml2N0JkRmtneWtNSmYxZ0FJQjQ0OXBj?=
 =?utf-8?B?eE1Va3p2L3ZlV2FZck9KWHBIa0dyOFZhQ25hQ2NROWt4RXBIdzJ0dVVPOGpP?=
 =?utf-8?B?b2FmbWMxRVVMTnB0UW9HZDlpdVBpdk5vYlhOZW50cEVFbktNQzFXOVI5aHNR?=
 =?utf-8?B?Vy9HVUxBTG9xc1M4aXdZSnFMVi9lYWdEcnZNMVdkQ0YyMTZRUnpBTlJUbjR0?=
 =?utf-8?B?S3FrclFITTBoNG9GWFVRNVFWbGdiaTdXaGw5OFkxUXZIa2xodWNicDB2SXZ6?=
 =?utf-8?B?L1BRamNTeWp3WDlZTnQxaFVtQnhyVlZET0ZkcmJHQ1ZGM3VzZnRlVWhZMysx?=
 =?utf-8?Q?0CRtXxnxz/HEowPijRsP2WiYVfd8c3B1ijGOEHtM1GKlm?=
X-MS-Exchange-AntiSpam-MessageData-1: V/aY1h86xCT+Tg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9dcddeb-6ae4-4332-63d3-08df500a318c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:21:22.4189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wsgngibpWd1EQIrmKo7JRgwFu8oeurP7ivB6LWSURW4E9QYoRjAHnYzT4L5rZxEoSvBqdd7dfgNzx8ViqDuoLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999191

On Wed Dec 2, 2026 at 6:18 AM JST, Miguel Ojeda wrote:
> On Fri, 27 Nov 2026 21:05:40 +0900 Alexandre Courbot <acourbot@nvidia.com=
> wrote:
>>
>> `From`/`Into` implementations already exist between a bitfield type and
>> its storage type, but these are not enough to support nested bitfields,
>> since every field is a `Bounded`. This resulted in some ad-hoc
>> implementations to enable this kind of declaration:
>>
>>     bitfield! {
>>         pub struct Version(u8) {
>>             7:4 major;
>>             3:0 minor;
>>         }
>>     }
>>
>>     bitfield! {
>>         pub struct Id(u16) {
>>             15:8 vendor;
>>             7:0 version =3D> Version;
>>         }
>>     }
>>
>> Generate these conversions automatically through the `bitfield!` macro,
>> as these tend to be useful.
>>
>> Tyr had such ad-hoc implementations, so remove them to avoid conflicts.
>>
>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>
> Applied to `rust-next` -- thanks everyone!

Note that this is going to create a merge conflict with `drm-rust-next`,
some of the Tyr code has been updated concurrently. It's a single one
though, and taking "theirs" should solve it, so more trivial than I
expected.

Which makes me think, there are more patches affecting `num` than I
initially expected, would it help if I maintained a tree and sent you
PRs, timed to avoid such conflicts when possible?

