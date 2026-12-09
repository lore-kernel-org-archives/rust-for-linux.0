Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826217;
	b=5cjrJGd4tp2PQSNjx9m8IY6rrCcxmu+DRwWbT2WHXAnfAVwoCgmgcCNmRtEkb4CIPiAg
	 9QuixFmKbcgOdrEIwgkEtodwx21rLXmqs9UwWNRu28cjZf0oeukw5aX8DGwr7+iX77dDF
	 D6GecHuciGwlvyYJMBN1+srheDoiNvx6zLiHOPFCIk5pl7QXEHRKMPa98MClYn9aWSlab
	 PUJshiPPVtiULCIDrc0A8K5u6rr0hCesQESqD09JAuShYpx7tOjTb3R/Ym6Ixg/WOL5kD
	 aH5SMCAoxezAMOrxr+dv/IaPk2IysrI15L4+VkDne7cxrctQqlzdw/MHB4hjglo48tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=hbTiBxTSnc5OOwGT6QM0gqHeGlpixiS03Twt+Q8FJaQ=;
	b=2Ot0HpDzvQsoVrQWjLe4tiIX6V1PegOMxvPx4ZgSPwA3QSYJl5IGD9K16oBk6Vm808XW
	 wjk4UT4TTOI9wnbOwI80HmskthYCk1TRYh0Li0lm7lEjEgFD4EH4g7SnK4jm4dYt4Xrws
	 bNjycutjT3YgYiH2IfKjbCs1B1jHtWeezMnNzT2wac9evP3Ff9uHQ/5HI0RybuyCVDwxW
	 RdJdJMrPPcaG9TsijkopLMJpZyyoZvLFeEBuaAujfU6+bP9Tql2W0WUYxWMkGMmTglV7R
	 OfLTShZBfVcJYMSRmZrhXE6u7WX471iohPGupuwsmwKSMpouPIsRwIN1o3JX1XnVGzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=C0wW6no4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.123
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021123.outbound.protection.outlook.com [52.101.100.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65835606A32F;
	Wed,  9 Dec 2026 14:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65835606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=C0wW6no4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GOl+FrM7jWFBseV5OkHDQ0mb5n8M5GVeZpjfX4h59VKsCqn7d8QQei6+vdVm0k/roXZ6I+KGbp+Y8p2pcLykPnU7TXdOV4pySnCNODjmAiKAXeSHcqY0TkF5wle2DRwBTz+w+wpx6ZXCTL+rXd0wWrpmYyp09WqNn8ecUVy9NCVFEXFUHlNQ/VlYAjCRB/GauSoNDXPkZsU8O2i/2OHuKpq1EinyFEDyHjo0dK3XTaneIkLGEXESdC7wJ5+aRYTiVTRoWQy05vuOZrvNzThZb/YxVq7p4zxbneZKtEo0Ir5cZyswoA1b4dhcRPDJGtXAa0aJOfWROzMyKBk1bWra7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hbTiBxTSnc5OOwGT6QM0gqHeGlpixiS03Twt+Q8FJaQ=;
 b=MlUgKuC5D3cLxmlJ6iBeLhLFUBwjhbYTN45cbYpGLLZ3dQaA0G15fNqhW5aEbJ23CR8nAOMI71eXsddoY8K3jshtc6qGd8r5+rSJr7hmNAVAfkb3QCTTD0sxTEHyjIop60/N5Xd5tynjAh2Uk9+J0R5Sm1JS01y+2PlERSsDzN38ndP+XL/6aiLqIepDzhKRaXcDXv3iRKkQiSlBPA4HeMjCA+lzpky2fLE7o9z8Tzmc36ic56z94/3CP49fyEatRHtpJFa0uhaHs9iKKfzIyIOiQZ7od14ySfWHUd0uK5vUmpbpzm8St5uIsAtDQRPn8C9WfoupcdGOOB2T5Q4dZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hbTiBxTSnc5OOwGT6QM0gqHeGlpixiS03Twt+Q8FJaQ=;
 b=C0wW6no4e/6zGSoJXRJuxBKUZHZohu5u74XkHxnQJJ9PH2RHvGGJw/H3/pXYAzbDdq4WfFPjbovh5qtYw6KIex335yAMx+rQT90LxaGecUE9CAnajYgcd8HtfMEzq/VyRs+Qy3pUfIXIjyWCBPtCpB+Qa9AAMm+ibd8Ye6eoHog=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LOBP265MB9073.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:480::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:23:32 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:23:32 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 14:23:31 +0000
Message-Id: <DNG9QE85XSMS.13IX3W93BFYP2@garyguo.net>
Subject: Re: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>, "Gary Guo"
 <gary@garyguo.net>, "Greg KH" <gregkh@linuxfoundation.org>, "Rafael J.
 Wysocki" <rafael@kernel.org>, "Johan Hovold" <johan@kernel.org>
Cc: "Eliot Courtney" <ecourtney@nvidia.com>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <driver-core@lists.linux.dev>
X-Mailer: aerc 0.22.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
 <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
 <CANiq72kLjbotSDAnhKvp1a9jLnBoQVbPd49hjwbciHFikj_04Q@mail.gmail.com>
 <CANiq72==1qVCFWhjBuNUp6jG5U2Z=M8ekL2XR5trO7h50hF0JA@mail.gmail.com>
In-Reply-To: <CANiq72==1qVCFWhjBuNUp6jG5U2Z=M8ekL2XR5trO7h50hF0JA@mail.gmail.com>
X-ClientProxiedBy: LO4P123CA0153.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:188::14) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LOBP265MB9073:EE_
X-MS-Office365-Filtering-Correlation-Id: e9d4ea56-2d44-4264-7c2f-08df560000ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|10070799003|4143699003|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2rwuYbr0YJABnfOzAoHgskP0sI0obFRyEs8yFlkGdNg6S4KR++dAyjCdPqstTbwyBWFIgyRmcdWIISZg2zhUEj+RTCIQcEC4mfaDyy2CM3m2lULcqSgGjp6CsSG6r7MwMaIzSe8HICGFkNsaqCNbIT5l4AzrhjEYOCVeW+JP0BVyFlG/CSf7g3x0Nt9GZw2lJeHg9m0P+OzasHcF2N3Oow2wqCSvYmeFEplW5JT+VR6l1/0138Tg+F552375p8enLu9QjhxuLANhNzXbKY9cheP8d8nuO1PN0yOA+Ruh8irsDGriVLbnXhTyglJKuo7+x5OE7evjjPMbF1ayAYy99plYU2e3VQBY2A3Ai/+WXiIeIE6n9NyMjpAFhGKuMCacUB4AK71rL4SCu4ZIPf+wp7/OdMebD8R0yxkZwXYppZBL45vPjM6fbAtqvBizB7Q1MjD0Yidkpk7hC5Uk7JZbdj6K6j1xR2+KqJg+/4WR2mCMPjmLyECJYUUz/UGVnvad9UvS/qH2om+UqUHSLVNGU9/o1LmPmbc/yQ9b8PFNuU3dTA9UjKmOzcPNuoNL5/nMN9NwjHLtdln6zUOFh2AhSJQSnly2SZjULoJya1QKRIIiQagNVPV7EE1Bo6cJ8pidkuaysQFgNGTAnxFginmeWayazEOjxgi+SuhRdZNzrFQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(10070799003)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWN0Mm83Mkx3V2RNQW1WaTB6eUt3RFJXWmlndzUyKzhJQ2Fsb2t4VHlLV3Ir?=
 =?utf-8?B?c0JJRG9mNk9YZ3pmS3M2WHMxYUFyQ25pcERnUGpWb25KYTJXdTdrOWRZb0o3?=
 =?utf-8?B?TDVXWjZyM3FocGZNTkFkVFJHNktjSHpZM2M2U0ZJQ3pIcnFtUmdIVkViM0tS?=
 =?utf-8?B?R2FzYVZtUm85cUZRL3RNb2Y3c3ZFMzNxM0JEaVdSSTk0VUxsbWpZa1cxVWJN?=
 =?utf-8?B?NTRqeGhSeit2aHRvTlBERmcrT2dMUkdmaStheTV5Z2hRNVRZTDV0QWNzMTg3?=
 =?utf-8?B?VGlBeEhyS01DdWV3S1pHWVVybC84NGNjbCtmNVJKT3IyclVaUDFSUmcwRjAx?=
 =?utf-8?B?WVg3WjBMb3piWG52OHRCMnVHU0ttc2dFekRXdldYb0NKcFBTbndhaFdhM3ZZ?=
 =?utf-8?B?OTBQUnl2Tzg5aVROak5Yem55YURLdWZ5QmZiZnpiV210Z3VXU3ptRTlhZjdV?=
 =?utf-8?B?dXh3TUFMTGs1d3dyQUlXV0piRmlEWCtTOEM0cHZnNVlITm5taStCaTU1Y3Zq?=
 =?utf-8?B?RXduWTNhbXQ0SzIzNzU0ajhjaERUSFBaeUVhaGhJcFFDVzFTN0VKeG5PL29Q?=
 =?utf-8?B?aUhiMEx2MG5RMWZ4Si9LVVJ4MFJtSHc0aU5vbmJUZTlYRnpVQktYa05VdUhF?=
 =?utf-8?B?cEwzNGRDQ3VPRVVTYU9xVEx3WjMzc1U2dDZqaGZtQzVVaWNwVDVaWHBycnZ1?=
 =?utf-8?B?SzhCSHF6V2QxTVlPTDVaMFRJRWZpVE83TnFmMndCUnE4UHU3TXlZeGZRMkZy?=
 =?utf-8?B?Q09idzJ3bXBiK3dlZ2JmWm9oTWtHOXlLNFNpTTg0aDlKYkVodWVwM2FmN21Y?=
 =?utf-8?B?RHF5R2ZCMDBNUkljTnoybUJrRWF5bC9sdjRsZUZCeVhFWU8va1hDNFQyUDNi?=
 =?utf-8?B?em5oeHg3eHppem1ra3dUOTV1NHZMVUQ1bVowTkVXemtpUktFbHQrN1VGZkVq?=
 =?utf-8?B?ZkNIOU8yTkdSa3hBZlE5dk95VERRcmNqUDJPYjlBcHhuZXk5bEhxRXVmQk5K?=
 =?utf-8?B?YUtEbGgrRUNBNkQ2UFY2RytxTXdzWXBOTG9oNEx3VmMvdWNiUWo2RUhuZnla?=
 =?utf-8?B?MUovWXFHeFlEa2d5SHBJN0FXZDFUMXJIT1RLVG9ab2pldG5KOVl5TjQ5TnUy?=
 =?utf-8?B?djkxTiszUUN5SmxYelZEY3VqSk9UZG05STM3WWJ2WGNLcEJCZlpPYWRnNHRj?=
 =?utf-8?B?Y3dwby80dUZTUllpT1FCV0tSclpZQW52b0llWUovM2ljMW51MW9rV3RxMmN2?=
 =?utf-8?B?cGduS0RUaWJSdmhCUDllUDczQ1owdTBPeS9OTU85Nnk1M1dLQ1dHWURYWWNG?=
 =?utf-8?B?c0J4YTBYei8yRVZWL1hmbWJhalQzQlJ2VmZ4dld2ZUNiNzRBMjI3S1dCVER4?=
 =?utf-8?B?N3NpODZraGE5SnM4c3JKa3BTNXZZSWdjZ0x4ZW9BU3BBdVZKZFBkR0RuT2s5?=
 =?utf-8?B?SVpIVlZKSzVxTDNjSko3cUVTWW9tbEVjUDRDelZRa0taK2RQM3lJcTlpS0l1?=
 =?utf-8?B?MmM4UjBqdCtLRmV6d0tKenBSUURVakdLbEJxZC8zNHp4VzRjbVNPdHM3dHho?=
 =?utf-8?B?NEVtUUVJTkdDQzEvRmwxUnVYVGRCWE1QN3FXY3l4a0c5TmlzYlhOQmFwU05W?=
 =?utf-8?B?VUJYNXBickMrTmlza0FCU2VWZUw0bjIwUnlwNEE0U01YRUdMaHI1cnRoUWxk?=
 =?utf-8?B?K3hXTnVHcjBTQllOcFdZQTVYbHl0bE5Sb01GTGxKNzFaL0JCTk1IcS9YNjg3?=
 =?utf-8?B?M1lmS0svblV3alNDUGhudm5wQWFsR3pyb21DOUQ1Z05GNFBob0JtWmpEQ3Vo?=
 =?utf-8?B?SEtMc3JqVnFMeHZ0S25tNFp0ZXBBdnR2eTlXbEE1bjhjbjB6K1U1bkNNZU43?=
 =?utf-8?B?WDVpM2R0aFFLWU5DNXk4Q25kS3gvVDZtWFR3Q3UrYnY0M1d6MDlwMG9lNnFL?=
 =?utf-8?B?OHlFUlNZVDB0RXRkcnpJM3NXYXlXakMycUk5Z2tOV3hLNkt5OFlJTkhVbWZ1?=
 =?utf-8?B?Y292VnJaUTFnQjJ6enV1YzhHTVYrZy9yUzNacDErd2dUa2pYLytmelJkTElL?=
 =?utf-8?B?Y2kyWDZVcmFZQVB0VSt0MzRmWlF2WUh5dmFrMU5pNEpjbzBvOTVaMWl6dEtU?=
 =?utf-8?B?aXJrcFZwUTE2T0sxbmNOcWVPTmhlSjVTV1BkRXVMZFhXdU5SL2lRU3RuUUN1?=
 =?utf-8?B?N0JzV0lUNmJFeURMdjh5SXFLbW5YQ2tvTXhJUlU2QUNaanArM3pYZW5qZVEy?=
 =?utf-8?B?S05HU1VBWE9Bcm1ubEVvTUd1cDNjblkrTm95TlNZV1NHc0FCWnEweHdsTXFm?=
 =?utf-8?B?U1RXa3NEL2YwdGdFR0RiSXN2TFJMdWpOeTBOZ1lPMlJ2b1h0WDV3dz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: e9d4ea56-2d44-4264-7c2f-08df560000ed
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:23:32.6742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fJnOPNqV8WaNcZyJegXz1XRoBm4TWRq2aqLltybMGXDXJddGyXQxkV/ry1mWvfZN2UGj0RzcGXWvhbHpe0GW+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOBP265MB9073

On Wed Dec 9, 2026 at 1:25 PM GMT, Miguel Ojeda wrote:
> On Wed, Dec 9, 2026 at 2:21=E2=80=AFPM Miguel Ojeda
> <miguel.ojeda.sandonis@gmail.com> wrote:
>>
>> On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote=
:
>> >
>> > diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
>> > index f0b9cb84e58e..126be49d9ecb 100644
>> > --- a/rust/kernel/device_id.rs
>> > +++ b/rust/kernel/device_id.rs
>> > @@ -10,6 +10,8 @@
>> >      mem::MaybeUninit, //
>> >  };
>> >
>> > +use crate::const_eval::const_only;
>> > +
>> >  /// Marker trait to indicate a Rust device ID type represents a corre=
sponding C device ID type.
>> >  ///
>> >  /// This is meant to be implemented by buses/subsystems so that they =
can use [`IdTable`] to
>> > @@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static=
, const N: usize> IdArray<T, U
>> >      /// Creates a new instance of the array.
>> >      ///
>> >      /// The contents are derived from the given identifiers and conte=
xt information.
>> > +    #[const_only]
>> >      pub const fn new(ids: [(T, &'static U); N]) -> Self {
>> >          let mut raw_ids =3D [const { MaybeUninit::<T::RawType>::unini=
t() }; N];
>> >
>> > @@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, ()=
, N> {
>> >      ///
>> >      /// The contents are derived from the given identifiers and conte=
xt information.
>> >      /// If the device implements [`RawDeviceIdIndex`], consider using=
 [`IdArray::new`] instead.
>> > +    #[const_only]
>> >      pub const fn new_without_index(ids: [T; N]) -> Self {
>> >          // SAFETY: `T` is layout-wise compatible with `T::RawType`, s=
o is the array of them.
>> >          let raw_ids: [MaybeUninit<T::RawType>; N] =3D unsafe { crate:=
:mem::transmute(ids) };
>>
>> Greg/Rafael/Danilo/Johan: could you please give a quick Acked-by for
>> the diff chunk above? It is straightforward: it restricts the
>> functions to not be called at runtime, i.e. they are only expected to
>> be called from a const context.
>>
>> Or we could move the example to a separate patch, which may be clearer a=
nyway.
>>
>> Thanks!
>
> I didn't realize they were not Cc'd from the patch -- done now.

Sorry, forgot to update Cc list when updating the series.

Best,
Gary
