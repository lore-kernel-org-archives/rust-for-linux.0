Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797940563;
	b=1R9Xwnuz+Qubj/kqWFK+7bBLGeelENY3WriKrPMbLpEv0f6Fwhh7OqTfyzjYPkup4ij3
	 mZM801KAoJQgRhBIMPhpD9m/aXlTbWRaDVGdgPJbJJvh5JBQa4o3ebCOMGvQW/1VH0auD
	 xhwxHbS9TsJmciRtTwErWFBVjrGLKsU8FEGfRjkka9hktIvsq37DkQgXw2Jk5G37Ffpbm
	 IceDL/N5wujexVu134JUXYOYS7pnL7I6rU2WyzlTw6pp0wc9rW5cX7cVMP0QMhKRtgTTE
	 vbqqGnYst57bv8W8KJg584JV5YEMuV+rnV/orR6qKAk1KEjbAvBtS9Dm2OhyosNoCLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940563;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=pTV8FG3y8ppA4JsLThB3KrD3ylk+MhGOd1K13rn2uZo=;
	b=Kn9OC+/eqTQxs9A3DGXwr/X8P1xH9EZFo4iA+s7fd/eNXbN82tXpFHSzRP4NQNSqWFCK
	 XO8KA/uUh1OVcdRjAVQRGlfXIU7Wt/113RwbVi28udjjI8a70JdTV6Pnzxu8cDJw5Y8Bo
	 HPVDbbk78haATXYo4o+/mMbqHvYt5YKA0pO+NPEYY20AQnqbDnDLhGEZk/njHBvmfFOgl
	 Ub5c9LCI2KBVUnCvaaOr9sZS7JwnrVzmNowXfxlEd9/IxcLUXBnXlEMIUOxEaH8MhR+iG
	 JXEAR+0fj1VhYaHRtozJXK+L2du6aBkDMuKaQCN1GRgqf2d4yj+7AcYw0h69tDZ6RqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="U/u8Iyb/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011036.outbound.protection.outlook.com [40.93.194.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2995606A31A
	for <rust-for-linux@vger.kernel.org>; Tue, 22 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2995606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U/u8Iyb/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JWJ0EYJEFANKqpdxw0sS28zkMUmHJoveIq9nxR8aKF3yRa3DTaZUM42vU5uxXTK/LGdI6EgFdlsx0CPvqvlcN8xktp9YGNduPHr82ia45qkl73x5GbhxF/+6BbyzWt+Gq5HTzlM6yL13v4+IBO/E9Yf97L2uAt2Dhprdohg4VdzJQdmChV1mljSFwdaPs3IxmqCmf7DmkQteCUbDUf15ePrWrSZcwIDNmbpUKaFYx87GAfAk44SUeRdxXC7M6McwGxV75AK057xognZjrFxmc1nq3mtVG5eFjoFguCH75UtoSi8JC8LFlD/tyuVsymmZ9HgkBoS7s8l6I4CiB/DxoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pTV8FG3y8ppA4JsLThB3KrD3ylk+MhGOd1K13rn2uZo=;
 b=nqXYfCgETIzGvzmr86QObUggxUIzSf30o0KryH869rcQWiV3/6WBTqZFZyKHDEzWtON7W0PYM3Uw3ue8IDPuECFVcPp8xcbjO6jefmGxRlcug2CUZG2zCfFD7VwWYq5eAR7Wy4oIe0hRshr2fmyADqIDaKuO2s0NwXt2rD26uZGnvb0KWTf01+l0NvDEDIVSNbMXtER/cnLBrZvhrMpcScoD5eyl4bTauIU+fnslJ745sF6vRRvjhm+kedomr1x5Ns77fpX41EkA3D/0Ka/+Rb2Sf+Fqk4MXAJ+3omn+lH3pE7ixssenAjKShEh4kIpM98Mo8cgUH7tPnW7eZy09QQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pTV8FG3y8ppA4JsLThB3KrD3ylk+MhGOd1K13rn2uZo=;
 b=U/u8Iyb/4z+YE46e0bSpp7GSVnpbRlFSenP3hclxanf3oItOqc5Vn5lIDm4eHRgZNoQUXvESW8AM5tXf+9n6oHA7NMIi2RN6cbDtGfZkkF46Fh7yO1s4C0pkPdCPRG/+Sx7ipcdvFaBuPXDrRg/6Bzpv+IvgAmAHb9Ki2ApoxNw0KnJ4naEGsbEj5xb18oOlzmvgWQV2elNaGXm+G4Iwu295Uh9Vzb2S3D7NF82fhuGRV6HiClFBPvS0FCZ/gaIKHeDh2hlPBzlEQIo2SPkMbkH3SEss8t3dBl+ktZfqs7UTRVod4fYs9XxDBWAXmA3c0DGtxpHtZz+7Mi6Zr3NIqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV8PR12MB9205.namprd12.prod.outlook.com (2603:10b6:408:191::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:55:59 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:55:57 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 20:55:54 +0900
Message-Id: <DNR8QG33XGJN.GQNDRE4A7XLY@nvidia.com>
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
Cc: <dakr@kernel.org>, <aliceryhl@google.com>,
 <daniel.almeida@collabora.com>, <ojeda@kernel.org>, <boqun@kernel.org>,
 <gary@garyguo.net>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <tmgross@umich.edu>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <driver-core@lists.linux.dev>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: io: restrict resource request flags
References: <20261222063310.614883-1-georgeandrout13@gmail.com>
In-Reply-To: <20261222063310.614883-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: TY6PR01CA0019.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::15) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV8PR12MB9205:EE_
X-MS-Office365-Filtering-Correlation-Id: b6564723-cfad-450d-665e-08df602289ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021135927099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	N5h6lM9oiPduUnkBT/YxCXcsqob44MJ2ROTJ/0IsRq+UtqRtxL7pXMttdjnLY8TXedbvpMvmFnXIH6pvhVy8eVPyZBNyFloI+p4AR6l8z3/08LUqJbdT+JYd8yLvj41hUKebw/I8lmdLemD9F/sdiQ/PWSW4Q7+gGL4KKZBxn5TCkeA7sSHy6cf8LGR/FspgY91GV1A9OL8tLAnjxy/6xuMHbvKxl0L1kDUg+wsyhGuUfL0grxfUQt1cLHVcDkFdzkAxbp2Fit/UHXelvU2mPnakkOBSBWawIPZsjTsqCrXfYOgi9BjlAEvpR52Z4AhagfhfAE7LS4Fri8chwpZyKF8YeB4kSBxgZ86iSyr6EWv7jIm0iSyFmpwU0vGiRXDRjnDGNYoFhTdrSXtOOhn4Xe1nSge4r3SI4QXg3hKNwhJy1uAImEWBEibP37DNn+vQuObHC/i1CxjWkNCIucgr5UqPyKtweKURYv+XAGDdEyD4LE8bvGk+7LWvJ322ULXjJ/5I97cR9Nshaa3kzd/LL3hkzalZwvsQPXpHZNYsDO7J7ZOj2CXXlqcykUyWbTdO67IOSBJdIQkvHpInW64JgnJms3DRzFSkAjL6fakfxz5yVrnJWXQQb2zAhmslUlT+2LQc7+QkLSOD2uFRHFsTfWh9JGcMZiMhJUDJFVbUBkg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021135927099003)(261021123027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2VLVDMvcUZxaXRUL3c2UWRBN1Ntc2ZaSXpteklIRVdjcHVWNEE4elhLTXB3?=
 =?utf-8?B?WCt0WGh6Y0ovT1Y1VmloM05WaGRPMTE0TWF4L0laRVZuNFpDcHU3TGJXWUNs?=
 =?utf-8?B?d2ZtV0J3OUJhQUs5dStlMXY1cnhMRHY2YytkM2lYckMvK0NjY3RjWG9nRzJQ?=
 =?utf-8?B?VTZEWWJkTHhBSWRMK0M1SjRrc25qUlArTm5HREcvb1hBSTBvajZwQWFBQUdT?=
 =?utf-8?B?QkpFZHlCUVZNTjMxN0k1dWFjWWxqSXorb2phVTFGcGpqZFk4ZTVPcWpJZ29U?=
 =?utf-8?B?c0poeXBESk1FL2tYL09ySk0vUk1JV09lQTk2Q0IrcUx4VlF1S2lMYW1RcjBw?=
 =?utf-8?B?Z3NoUHcraFNSQjJzMzJlUHQ1cSt0dXl1SWhzWCtrWXd5TlkyMml0bFhYazRX?=
 =?utf-8?B?d2o4WnBJbzhGLzFSdlR5WWs4MHRmLzE3aGF4S2pIbTdKaFlaNHdSVVZJVk16?=
 =?utf-8?B?VlFBR0lvdzcxaXJEajlCcnJ6a2U0U0RHZ3cxelQ3cTNvUlhCbnJBY0NuSGN2?=
 =?utf-8?B?OTFTM0ljMWwwU1dHbXRUbDYrNlJFRnRCVUh0eGJOWlNUckNvTWV0NjFRcktp?=
 =?utf-8?B?WENVejJEeXFNZlh5STRTbGMyOGhtLzhwWDk4QU4yTEpoQ2pFK210RVZqQ2Ra?=
 =?utf-8?B?Ry9JdFVjSCtrVFhXTWN4WDJ3YjQzb0JLZ3JFYlJ5Ym9PTy9FN1JCb1VlaU1m?=
 =?utf-8?B?TmlGSHJKbC9xT0hjbnFxZmhFa21UeWdIWUFDZEJYWFZzeDVTODJLRzQwano1?=
 =?utf-8?B?ZkhzcEpzTHltNHBHakZ1WUZwTm1UcUQ1V2w1TVJ1YThtdjdwTnJvc0VFaEp1?=
 =?utf-8?B?SlNaQURGWnVYZmZnVDl4d1c0d0MrcFNsSXFXeUlBY3BnTTJydHZZcUVQQStR?=
 =?utf-8?B?ckxqMWZKSnRHSHhRMGZ2M3dPSG5pbjQ1SjMrOUZHUUpibnB1QVlxYnFzNHZS?=
 =?utf-8?B?MGZnZy9zRVcyd1ZrendGZDJHdzJ6aDQ2ZmxKYkc2ckJiVG1OU216Y3FhcFM2?=
 =?utf-8?B?TzQyOXI2MkFXdzZFK21CVitoQnJiMHZCOTF6WThrcS90cUVkNFBTVTJIUkpz?=
 =?utf-8?B?azZXMEFOZ01DVjZRQi8wQUgrc0hURmJzek1DbDBXTkRXMVViYWYvYmszdThO?=
 =?utf-8?B?enBxVEdXN2F2dnIxT2k3dkxJVnh4dWVTbzBQRXZHRUhMZnhJbWtxYWFCeDZD?=
 =?utf-8?B?OVZTSHlGS3VEcjZSUnBKTHZjMUt6L29vNEV5dzhuU0tyMStGVmJNU0FYOFdQ?=
 =?utf-8?B?UTFrT1ZJaFQvZmVPYTg4V3ZvWlB5MXpRN0txRXorVUVlNjNNUVZ3SzQyTWJF?=
 =?utf-8?B?VmZQWXQ2LzVoUmhKMklwZ2xlWGt0QXVuNXBxcUJkem90djhqTCt4MDhmejdn?=
 =?utf-8?B?SnV6VkQ1TllZejZUZDA4Znc0YTJDWk5XNG9wZTR1M0RQTkNxOHVDa2l5TFhC?=
 =?utf-8?B?YmUxMnJ3OFArR05Hck5taFlyc2hLNnJNaEpxeHE0ZVdsRUpDNWMxQlIwUUZr?=
 =?utf-8?B?QXdjaC9DMVJZTXZVZld2M2JuZGh4LzdkdlJXSnptdG5aZHFaUFpaNTNTa1JL?=
 =?utf-8?B?MkM5a2NKRnNNaFRKRU9JbGtLcWpqQVJ4NGYrSW5BNkRBZWY4ZU9UenNwcENR?=
 =?utf-8?B?THBnVlBoSUx2bmQ2czZqM0lwcklrY1dGUEZtcDJ2SWJlQ3J5SGsvUWJtakRW?=
 =?utf-8?B?LzRITDVyMjFoMXlmRzhudVI0eTdPOHRTOHRKNUJlcFlneDBZb21pc08ySzBx?=
 =?utf-8?B?RkpzdEsvc21Lbks3MDUrWjhIWTJkeU5OZFY5UENhYkZGUTk2eExYdWthck1m?=
 =?utf-8?B?SXpTSDljWjd1M2Fqa1V3RWFLbHRhV2d3Z0kwQkpQeC9MSm9jTWJneUJQLzcv?=
 =?utf-8?B?TlJZR0FkSmV6V0lIcjZWWnFIa3l5T2c1b0NQdzZHWkF0L05ac3llVEN1S05C?=
 =?utf-8?B?cnIzcS9ZR1hzM3Jwc2lKSGw4R0NKalFYakdzWFY1azZkU0VsSlIyd0RlbDRt?=
 =?utf-8?B?UnJYVjQyNUtsUWJrbjBEbC8ySFNLYzJMQ1k2ZkRobVVZVDRZNEsweXQ5SFZN?=
 =?utf-8?B?SkhWeGlTVkVOYzZ0RjFIeGFsaDhRWFk1U1pSMEVLYXZuS1k2cE9yYmI2TG1T?=
 =?utf-8?B?YmJPTHFqcFZYK1JJTi9nMFhuV1FLSWxHU2NJak42L3ZkMyt2T2xYdmRhUTMy?=
 =?utf-8?B?WWMvU1J5cjVYZDFpK0ZKbDBZTENpUlhMZnpTTHh4L2crN1Q2OUJwd3VYS3Zw?=
 =?utf-8?B?SkJCRE02U2FnVndTcnFIVnNnT25ZQ2YrcmxFUEtzVHh0VmxHZGhQVXVpRzhr?=
 =?utf-8?B?WEFVYXhoVFhTSkpCQTJsMVJMREkzcUlkME1yQ3A2UDdUWEF6TGlhdzl2R3Zv?=
 =?utf-8?Q?8/Iw8TGzvvJRLvynwjemPAX23kQEbzKCIysV/lhs+IIv4?=
X-MS-Exchange-AntiSpam-MessageData-1: AZJoatciifRu6A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6564723-cfad-450d-665e-08df602289ed
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:55:57.0941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YlhHRlcXbPVjdK0Toa2Fwl/2KQcEv2WhLpTovbmmSQp78JTorhNvVb2AGHil/85cj+VTOW6WNgNbL9Eny2aCfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9205

On Tue Dec 22, 2026 at 3:33 PM JST, Georgios Androutsopoulos wrote:
> Resource::request_region() passes arbitrary resource flags to
> __request_region(). This allows safe Rust code to incorrectly mark
> non-RAM resources as System RAM.
>
> Consequently, memremap() can return an invalid direct-map address.
>
> Mask out flags other than IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE
> to prevent callers from overriding the resource type.
>
> Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
>  rust/kernel/io/resource.rs | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
> index 29771355cfce..78ead20bb06a 100644
> --- a/rust/kernel/io/resource.rs
> +++ b/rust/kernel/io/resource.rs
> @@ -98,6 +98,9 @@ impl Resource {
>      /// Exclusive access will be given and the region will be marked as =
busy.
>      /// Further calls to [`Self::request_region`] will return [`None`] i=
f
>      /// the region, or a part of it, is already in use.
> +    ///
> +    /// Only `IORESOURCE_MUXED` and `IORESOURCE_EXCLUSIVE` are used.
> +    /// All other flags are ignored, and the resource type is inherited =
from the parent.

Technically this works, but look at the only caller of this method so
far, `ExclusiveIoMem::ioremap`:

    let region =3D resource
        .request_region(
            ...
            io::resource::Flags::IORESOURCE_MEM,
        )

With this patch `IORESOURCE_MEM` is silently masked, which is the
correct behavior, but the actual issue is that we can call
`request_region` with an invalid parameter in the first place.

The problem is that `Flags` mixes the resource type, type modifiers and
request modifiers in a single location. A better fix would be to break
it down into separate types (preferably using `impl_flags!`, if
possible) and use the right one in `request_region`, so it can only be
called with valid parameters. That way we could also add
`IORESOURCE_EXCLUSIVE` which is mentioned in the comment but currently
absent from `Flags`.

Then no need to mask things at runtime since the type system enforces
correctness.
