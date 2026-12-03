Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313487;
	b=10OivEkHPkyFJ7m2k+2w1MFIiIs0kHCUzJiFKr31wl0pRQ2AQPXS1DwOycSt5WxstDph
	 IEP2LzbV8BLbAuB2VIRFnUQYmOQeikMrSNBWanriB/k1dbvKeQt6ESfQ2N1xtOK8h+J8c
	 IO5saYANA/8AadxMJrgYY6CLzU1WkHg2ZL6+AYwZzZqfI3z5l74Cq73+dgZPuSeYDizXt
	 TFlFzQzS56e7XVJPkJWbqXR6fk0v37eIfhE8dlk1LiG740wzXOYuyUdReWBecDxuXmHyE
	 eHHsyn4YPsMEK+Ztq5W9O9DMS2Hxv7i+USByDNiHuYsevebnIBBrEbCFU/2HQ7h5CUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=5RmJhqo40PG3S66RmUDaLazMZq3ePTYYFZTKsqSYuAY=;
	b=ah5AMcnCgGT6+3ZLfYrNUqbRk6hdtlA9E9Im5CCXERMCbt0Epkaq8kY+vTFEwC/9oOrj
	 4YHfYK/VXT8hQqEoO755Haky0zgFMjkJxYlL4PVE0Yr8f0IRrBgCB1IHop1GzTqsq39pk
	 W9RECYOLsqxDG5n9hohQ6pPr1Y0uxIoXGHxaoHv7yQKzjR1I3o9Ck9j1CoJ7F89jZTwFu
	 2y7ZOrPJzzwDeIdQYpDO+DpG42dyjZbY8BOspBSEnnUHs+KLFpYsAt+rjoPdL/bOwiRkX
	 Xlwk5uwOKRaeAWJfeb5aXzPN/oaWJBHKDBO2Ch5ndU3Vt25Majili70XpWKrMBHLHsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=cGxRYX4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021095.outbound.protection.outlook.com [52.101.95.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F88606A6A2;
	Thu,  3 Dec 2026 15:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F88606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=cGxRYX4P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hqBU1dfGfHCqGY7Ox1pnceum10BHizfpPxLfNz0iYd5VVgNkmAaCztes57rnpBWzoLeZUIyFzYJOe4bXBqd19XKD5dAdQ9dxA2pAaPY/BBUG62r3l01bhVSJW7l9sFszupJ1xUuUgmo8L0rrnbpSjK8UosmQcQWP29y1Z/Goz6PxC94MVrNzw1HyMS/RVdCLm7Ebo8B48bLF9GYwZEANXbbl/jikO93XWyFx+bygGMSA55iYp5ewSPJ7jKgHu+ljfL0GuuySpF92RorDAK25yk8iKqRYZNpncqyxVHA4xXufBEmkipmOtJ1suRfdINT7b0ah3MOjDI470+HokTLiHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5RmJhqo40PG3S66RmUDaLazMZq3ePTYYFZTKsqSYuAY=;
 b=L+8OH06CfKkTxRDP4MdWw4sajcfS0dTxpq2cprmw4kjf9qD+CIou7ZrG2G5fSjq0emqkaLmKlZ8JwnJPuh4cnL9IFYcoeKjK0VJNBBJvzT3i974Xo43ALJiDsE4dfZWLZnbEEL0c6Ap4XD3cEy2g0Qij2gSMODicFsPip97LyGt76lR7r+wbOUCaQmMt1qeg4dNfTHZ8MdvwHjl/UcuM/mosrGrDO01Wn/+WELgYFSODFXC4RJeKJF7/4hwm+cqEn/DIcCkz6eVuXLnGPzhrDcN2/5k66D7S21qoxidDAbr8B00iSg43CKzh140tqcd+Lkz4m79/UfZr1TXGD7jviQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5RmJhqo40PG3S66RmUDaLazMZq3ePTYYFZTKsqSYuAY=;
 b=cGxRYX4PlQYrFSLk/DzCC6hCNFweejgI/sivhvvX/tRjeejOVe57DguzRvRD7RtvLtgLQ7C5Zqu4z8qX1aX8zuPbqazpjF8DA1q5kBBueRoMnymr9iwZhrP/CKt0Zkl2eS0G7K22vfyQAu7mBiDSEpErPrbch0dZiLY1IevkIXA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB7377.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:57:58 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 15:57:58 +0000
From: Gary Guo <gary@garyguo.net>
Date: Thu, 03 Dec 2026 15:57:45 +0000
Subject: [PATCH v2 3/4] rust: list: convert to use `#[macro_export_scoped]`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-macro_export_scoped-v2-3-55d1b09238e2@garyguo.net>
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
 Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 driver-core@lists.linux.dev, Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796313475; l=4119;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=+msUFSk3VisMFoRgL011HrCdDsS216c7GLW7NWKsEZc=;
 b=T57BezxoMZu/pMwts8W9L47JblQv9dskZvIOO+IkTQRwe6BHHH1f0ozBBReJN7iyEm1kXC490
 tWb7Znp5LKQB7DqWT9ajxpX4sM5rBZVypiEY8LqEZRNEiKsc93jnMzE
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P265CA0136.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 3da12242-9fad-4fb1-1765-08df515632fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10070799003|5023799004|261009223027099003|10067099003|921020|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261102130727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	cYXKaM5g3RWjyVFrR6aWv8x2ijha1jLKiFEgHnFBnPlC4NpL5XNj+59+M82eXohv1xiRJ+VD7iR2JKiyBCYNdkm8TjHzTfjNDvDkt18EckUfCpqDOjJFnoYBJt+t7J7USYbXjOWctsmVh6wQAYGK/VDFYN/U1Ok7YEn40ovdNfrq0t5S3M2Am9AsUhBTrx1DRx3GP0rQ/9Xazs+Tnp5C6pgY0Sz/v9wUEl2uMzs4jfRcUgCqwNCV9w5lYuGV9BUyeBZwMu1SiLS3dXcDAWn/PtGVytrME2zl6IpN9yiYhbNmGPHmRc53xqTDEAJDhSJYcJYHcGBawpDz1/vfot6wDMfA1K+SG5grTcBSkNzYUo3U+c/KfCzEllwW7DuV4zfnN7AhstjSc78Bd64E/XKU5jkeVdQCmV++l/cOAdX3a5jOp76RbPao8nwXXOJZKAna9xMrLChxuKiVJb6FqcYu/iXiU73amtKr4T3ndfSuozs3rO/Xed+pYMpcUCg/L1vpwP4BU/Vy9KRAxJY43ZW7IvQIq6Ei+J0KWnTKMmYEZJ5SsTPnzSdr6riMU8+d/kKNKhoQm3S55Sq9Xb24UQ9bLKDPm3S6coY4pUWid3cxWLfeJ5QvSpRJDXjj6JCxoU/TX4rcz+i91RIzncv/owAaxSz6qQhJQ/gzCHmHX0p/sEoLeSaC6DW27tGouzdkVwGOIhVr3QvKuLr6Wv36VZBOtQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10070799003)(5023799004)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102130727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YUx0U2ZrN0hyNGxjZStDb1VvY1VEWG9WWElFdnJpL0l1VlovSndaNmtkVnVX?=
 =?utf-8?B?UTBBUkRHS1VDeWF2eW9XdVJzT0lRRGs2YWNaWXRWaEVtbk0ySWdOTG1hTG1w?=
 =?utf-8?B?dC9uR3h1cE1HNHVyQTI0aVU0bDRjR3NnWGFRTi9Lck81Rksxd0JRMDNkRHFl?=
 =?utf-8?B?cEY5dE5FRWczSHdYdG05NWU4UlliY3d0OWhUczVUdWF4KzNhTmh3b3QyOVRQ?=
 =?utf-8?B?NkpnZWFDZDdkL2loaUFIQUxnZzBtb0EyTEVQRThHZHkvazZDMnkwWFZpZlNv?=
 =?utf-8?B?Mm5kV1d2Zk9zNHBwMlRzS095eTR5Q2hCUjVteGFET2ZnQlRZSEQ2TW1pVjdi?=
 =?utf-8?B?VXRFcy93N1lTZmFmUUZpdEhuYXR6ZTZRcWV5cmNHTDZGdVVPVGgrNHdFa2p4?=
 =?utf-8?B?UXV4eUQ2cjhmYTlwZ2hlYnR2VGp4bmE1b3ZiNWdDdi9kallob0ZnSHlrZHJ1?=
 =?utf-8?B?eXE2UjhKcDVIRllvVERCNVVueHl0bFUrczhQY21CN0llTFhXMjVQV04yOGN6?=
 =?utf-8?B?NkgzNDBwby9HQ0NwWE5QdFJua3htUmNqU1NCamgvLzRWeXpSdkw1SlBYWnc4?=
 =?utf-8?B?WFlKT2MxM29HL0x5enplUVYxUnkxU0cvdjY1cXNZb3JlTmIydXJiNEI2clpp?=
 =?utf-8?B?RlFRWmh6TFB3aXp0RjNYWlpQeHYvbnZaaCt1YXE3UWxGVFJ4NCt2aDlYUU8w?=
 =?utf-8?B?cTZDOWxVSzNOSjlBajJQL2dCSjVZUldYTW95SGFkZlovR096eGpBcnJlZU1O?=
 =?utf-8?B?ZWY2WE9kYzkxd3NEcjlicjZYY1pVVHpyZC9VZXFsS0xtZytHQVhKYk15Z0VV?=
 =?utf-8?B?NTRPM2liU3V2c1ZnU2U2L09CVlpPUERTdlJvQThLS1lhTmpQeWJrQk41LzBr?=
 =?utf-8?B?UmNKWG9WajkyMjlFRytqQ2VqNWN0alFwWG1kMGVDOWMyb0F4L2xBZ0tUV2JP?=
 =?utf-8?B?bEhUZTVmWWkxRXlIR2NCMm9ObzFYLzVWME1HWkc5UGVpeVNIOStndlJ6YXg5?=
 =?utf-8?B?bzB4Z3dwejBkVTJXTDhDMEJmUEo2U0FkbXlpd1hyRFdhN2wvODZBclhQS25W?=
 =?utf-8?B?ZjZBREVVSUtOZkxId2xnQ0FOdEhicm5lRzZDSTA1NE1rRmtFRDloVHdzeGN0?=
 =?utf-8?B?Y1drckw5ci9EU1ZGTzk3a1NNaTU2Nm0xakorQW9jd3JsMUo0OEN4bnl1UEow?=
 =?utf-8?B?UlZjV3ZFek90ajdlL1VsbEN3YWR4bDRadEZjWGpzUHdLUUE5Tmc1UjZuRkx1?=
 =?utf-8?B?ZVNYVktOZnlUeW00aVJ3b3BxbU0zbmlMZWIvSkE5MFRsRk9DOEJleC9ZSGN2?=
 =?utf-8?B?dUpLU0paUU9WQ1J4NkZnTDYxNGF0T216WVE4bldpTjBMckJWRms3YnBTM3ph?=
 =?utf-8?B?T0Z5WDlaMUJ5U0RJeHZFWlJncW8zN1JmQVYza1NpaFlZRGMxbGJNM25Ca0JL?=
 =?utf-8?B?OThOZ0V6ZSt5a2kzYUNEbFkwUzNORkdKN3cyUVVPUEdjVURCZFNQaTQ2bGNp?=
 =?utf-8?B?QWpFTUF3QkpGdVdTMXp3bmFjSHk1dzJIZUpLTWZqd2ZXR3Z4VGNqVmZoaVlT?=
 =?utf-8?B?c0lqbE9WVWtsT1pFdUpDa3JRNzd4SmNOQjFKWElZVDIycnFSUXErRXpkTHRL?=
 =?utf-8?B?M291WU1WbmJ1cDV0WE9MUGgraCtueEZ4QXJ5NlhkQjFJMGJwNVhHNlRyRlJy?=
 =?utf-8?B?c2x4cGZSK2hjQnNvbis5Zlp4dEFnS3RPN1J0U1U2QmpLb0RWaG40bk80N0FR?=
 =?utf-8?B?OTV0UTBkUG52djJnRS8zb1lrSDlld3ZxSkh3L0NVL0ZRcytXZ2x2Q3RVb1hW?=
 =?utf-8?B?TEJ3RTRsbmladitvakVzM091dHc5YkZpN2tnQTJPd0FidHE0ODZzS3c0Rk5z?=
 =?utf-8?B?bk1pNC9qa21ldkV3TEsrVzB6R1dwU3RlbXZMVTJqOURublZRckI1Mm5kSEEy?=
 =?utf-8?B?T2VxYzJEZVpiSUNXSEhsS3VYdmtEbUVsdXY5K2JvZGQwcDlzU05uVU43S0th?=
 =?utf-8?B?NTdublZCMXY4WmhQMm5uM0FZVno1TTB2K3Bwd3FtdTJ4WEhNWEloMHFNZ1Rn?=
 =?utf-8?B?K1Y2NEdHUmtzY0FVcUIzQkYyU3gzMmNWMmIzRk5lUWJ0eHVUVC9TNDFNM3pw?=
 =?utf-8?B?Q0Qza3Q1Qml0Z2ZsTXBLUERvTkZ6UmRSZklDcjFTbll3MEtUZkd5Z3owZ0RP?=
 =?utf-8?B?Sk9FQmYrOEtkcU5mMDdEcVdJQTZMUVV2UXB3RUpEU0xpNk82ODFzY0Naa2lS?=
 =?utf-8?B?UjRyeDZ0MUtBdVpoMHlJdGljbEh3aUwzWVZmVUduSkNqSVFKVTYwL0VWK2li?=
 =?utf-8?B?ZnhZTzlhMGZYNE12VElXNmlNQngxMVJtRTlTcHJwbFNuemFoOE5VZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 3da12242-9fad-4fb1-1765-08df515632fd
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:57:57.5911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IrfbWI9St/EZaZUA29ZjYN12mzOAZFKfqFeI7DPfs4dsFZlVc8ISmrtvgOXN0i7Fh9MHHMmILOQWrDAaAexNUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB7377

Convert list macros that use `#[macro_export]` + `#[doc(hidden)]` trick to
use the `#[macro_export_scoped]` macro.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/kernel/list/arc.rs                |  4 +---
 rust/kernel/list/arc_field.rs          |  4 +---
 rust/kernel/list/impl_list_item_mod.rs | 14 +++++---------
 3 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/rust/kernel/list/arc.rs b/rust/kernel/list/arc.rs
index 209b1173c826..9bb6d2e8104d 100644
--- a/rust/kernel/list/arc.rs
+++ b/rust/kernel/list/arc.rs
@@ -81,8 +81,7 @@ pub unsafe trait TryNewListArc<const ID: u64 = 0>: ListArcSafe<ID> {
 /// The `tracked_by` strategy is usually used by deferring to a field of type
 /// [`AtomicTracker`]. However, it is also possible to defer the tracking to another struct
 /// using also using this macro.
-#[macro_export]
-#[doc(hidden)]
+#[macros::macro_export_scoped]
 macro_rules! impl_list_arc_safe {
     (impl$({$($generics:tt)*})? ListArcSafe<$num:tt> for $t:ty { untracked; } $($rest:tt)*) => {
         impl$(<$($generics)*>)? $crate::list::ListArcSafe<$num> for $t {
@@ -127,7 +126,6 @@ fn try_new_list_arc(&self) -> bool {
 
     () => {};
 }
-pub use impl_list_arc_safe;
 
 /// A wrapper around [`Arc`] that's guaranteed unique for the given id.
 ///
diff --git a/rust/kernel/list/arc_field.rs b/rust/kernel/list/arc_field.rs
index 2ad8aea55993..b59e61e90fe1 100644
--- a/rust/kernel/list/arc_field.rs
+++ b/rust/kernel/list/arc_field.rs
@@ -65,8 +65,7 @@ pub unsafe fn assert_mut(&self) -> &mut T {
 }
 
 /// Defines getters for a [`ListArcField`].
-#[macro_export]
-#[doc(hidden)]
+#[macros::macro_export_scoped]
 macro_rules! define_list_arc_field_getter {
     ($pub:vis fn $name:ident(&self $(<$id:tt>)?) -> &$typ:ty { $field:ident }
      $($rest:tt)*
@@ -94,4 +93,3 @@ macro_rules! define_list_arc_field_getter {
 
     () => {};
 }
-pub use define_list_arc_field_getter;
diff --git a/rust/kernel/list/impl_list_item_mod.rs b/rust/kernel/list/impl_list_item_mod.rs
index 5a3eac9f3cf0..e3ec79089696 100644
--- a/rust/kernel/list/impl_list_item_mod.rs
+++ b/rust/kernel/list/impl_list_item_mod.rs
@@ -4,6 +4,8 @@
 
 //! Helpers for implementing list traits safely.
 
+use macros::macro_export_scoped;
+
 /// Declares that this type has a [`ListLinks<ID>`] field.
 ///
 /// This trait is only used to help implement [`ListItem`] safely. If [`ListItem`] is implemented
@@ -28,8 +30,7 @@ pub unsafe trait HasListLinks<const ID: u64 = 0> {
 }
 
 /// Implements the [`HasListLinks`] trait for the given type.
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! impl_has_list_links {
     ($(impl$({$($generics:tt)*})?
        HasListLinks$(<$id:tt>)?
@@ -55,7 +56,6 @@ unsafe fn raw_get_list_links(ptr: *mut Self) -> *mut $crate::list::ListLinks$(<$
         }
     )*};
 }
-pub use impl_has_list_links;
 
 /// Declares that the [`ListLinks<ID>`] field in this struct is inside a
 /// [`ListLinksSelfPtr<T, ID>`].
@@ -74,8 +74,7 @@ pub unsafe trait HasSelfPtr<T: ?Sized, const ID: u64 = 0>
 }
 
 /// Implements the [`HasListLinks`] and [`HasSelfPtr`] traits for the given type.
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! impl_has_list_links_self_ptr {
     ($(impl$({$($generics:tt)*})?
        HasSelfPtr<$item_type:ty $(, $id:tt)?>
@@ -98,7 +97,6 @@ unsafe fn raw_get_list_links(ptr: *mut Self) -> *mut $crate::list::ListLinks$(<$
         }
     )*};
 }
-pub use impl_has_list_links_self_ptr;
 
 /// Implements the [`ListItem`] trait for the given type.
 ///
@@ -182,8 +180,7 @@ unsafe fn raw_get_list_links(ptr: *mut Self) -> *mut $crate::list::ListLinks$(<$
 ///     }
 /// }
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! impl_list_item {
     (
         $(impl$({$($generics:tt)*})? ListItem<$num:tt> for $self:ty {
@@ -358,4 +355,3 @@ unsafe fn post_remove(me: *mut $crate::list::ListLinks<$num>) -> *const Self {
         }
     )*};
 }
-pub use impl_list_item;

-- 
2.56.1

