Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313481;
	b=mvPEEetaPmAzrwfPoouBtAwglRQ7W98LU6BM/oSVcy0yIvvYthw0cf8WU7nCF2/G6lia
	 ht7Rc/sX/mGc4+4drfGGHC8URaqdW9FqzHpvyhPX42xjvhxIApC1MVUcTBQu2KY4tqRq7
	 uxYg+1c1rj1qGH0DbGlVnl+Q497gPyUr8/bAjbgdzuDBbuQlqtWa/GWoszL31vyu50VbB
	 B1pLDGaVZHh1uXqx9STemSVn3nDbI5OX22uQuLkoxo4PKll+BlXfHqLRP/9GXpMlKgabA
	 DQNU2W0DBsbuM0im1fmi1wugW4k6JUtrGwLQqMIc7QPibkAPQ+v2zbHLyaiVLSuUm9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313481;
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
	bh=WDZbxm6RjxW4TF58IPfd+PQwNAuCFimMkwjS1AAhdbA=;
	b=qIBRw+/2gb13Eqr1kpXgVEA7pIpe3NqkPFZRZUutdRyRARDPpjIYY0YWgR+HQLR2p8NF
	 7qF7etYwBdnY82dnkXEr7JdvUskPrToqyyKZAX0L27vSTn2Zf7mnmN11CPaMCJyast+79
	 IjMJezyRXv934V+dcB91waSWnwnu+zN2H1qExdQsCpKrxuths0Ud1djzmJNKGXpldAwtM
	 ytmqcKge5pOJ8gwP6ZFI2L6gaxqNzCiY7Zeds9vMyYJUpyUbvU6PxRXWKqGgQ/HjH3iAF
	 i+6o1lMd10UmyovfuTTaEhiZkNFT6gsQbVyihNMXyHPHixEhc6y7IZdMazvEiSAdHsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=vGqtwNMC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021095.outbound.protection.outlook.com [52.101.95.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F9D606A330;
	Thu,  3 Dec 2026 15:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F9D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=vGqtwNMC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LoPFsHEKPhgQgbC71FJL7xyXkJVxm83DHzJqvb4750/kUr8xUnwvBjGmh8HYKcMnyeAYHKldfZdrKMYeSdfv02Q/7j5RXdTP/I2VMkCz88ma5Va3hpdjKLm06mMuCNnJyZOx3bozpkLW/lLlu6RXd4yRffxOMFlOaJwhnGbtixdfHeB8sMWsXtNNBgiTE2VKAa7Us8TV9+Zpu2FZKIuo4Ggao4lriylbfglYRAXXf4J7g8s5+3JOmq0kE8Xx3mLT7r1WTQ+ccOgXKLehQECpgff3n6iAherNzPjkjZa486tq4XTdwPKav6ihDU3k7IbsqEXuB83ELzvmRm5SZHv4/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WDZbxm6RjxW4TF58IPfd+PQwNAuCFimMkwjS1AAhdbA=;
 b=Pnky3iavFvSVy+WwxSBRnePGLyrjZcw+zKOQwcZQo2VXyTJi8NMwJa9JKi0JSznxLxR8pDj2Ym//li3aSoj0FPpnQ5tZoC4zOwBxYDLoPc2hELiuTaZnbeGKMcPjqoXPl1ta1hILf7KQ5K6U/6GF0+Hiv9BuUN4No5LHIaRervJ5qvpEW/zWtLS49v56gWJxMHxaF+God242c93+xmWAb71cQ5K10bYRYMzfmMAGNjyPWFI1avsoff6U7bC0EQfzPkzFvearSHa+gFaVkcrQhIkof4OYy2W3i8QdV8s1HICR18wxJ8x2HY6HzF6GKbtBDA2MqWRhTCYsqFtBN0dCVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WDZbxm6RjxW4TF58IPfd+PQwNAuCFimMkwjS1AAhdbA=;
 b=vGqtwNMC/utZ853pxT2zNonHL0QqM+4tXAlLqO9rugejpvRwgrnUZ9FpN90GqAQ3GXWFbkiJFnTf9tIjmJaFutCtYe3DiWcxSAouF6jquxJzPmsdYG5KCTZ+GiuT81hkXBKo1kSI8oovd18SFzIfr50oznqQSgamo0/0wIihQ34=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB7377.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:57:56 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 15:57:55 +0000
From: Gary Guo <gary@garyguo.net>
Subject: [PATCH v2 0/4] rust: add `#[macro_export_scoped]` for scoped
 declarative macro
Date: Thu, 03 Dec 2026 15:57:42 +0000
Message-Id: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OQQqDMBBFr1KyblqTosaueo8iksSpptBEZqIo4
 t1r7L6bgTf8//grI0AHxO6nlSFMjlzwO8jzidle+w64a3dmMpNFpoTgH20xNDAPAWNDNgzQ8tz
 CTZm8NVWh2N4cEF5uPqzP+sc0mjfYmFQpYTQBN6i97dMLR4rXdLiHOaZA7ygGXI5dk0ii/xMmw
 TMOZamkEZlUonp0GpduDBcPkdXbtn0BMOfz+OsAAAA=
X-Change-ID: 20260811-macro_export_scoped-5ce38b5db968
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796313475; l=3017;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=1TiOBS6o+xhtH4kQ0OmNs7R0DjZtCYpfVPgSyFir5Ec=;
 b=vwX3pUniPcsS5jhbtgZ9+e5fCeSSirbRwztz/1d4IUG3zGb9Gny/4dYv7zaZW74g5ok+2EC3U
 xX/o7J2qFx0BGOUMbhjJo9BrKAGNhnqvzaeIR00u97JRxDP5vI7J/e2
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
X-MS-Office365-Filtering-Correlation-Id: 3996c614-98d4-48fb-e06e-08df515631ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10070799003|5023799004|261009223027099003|10067099003|921020|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261102130727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	BJ0VI935Rne5pitj/TObXycLYBlScBHyd+prTodSPHjrYE13Dz7Ca+LJT8QXrQqeFMx0fywOBXwIvkIS0CG0cmUOuuwTnzoJknXfBT6hzJcXZq2/pj/ogE4THN/38z09qKPErfHcjO3et9LjZLJbvvsImTDbZoOxYrYlI5AM2yTGzujehalC//xgOUVO56t00mPjPc6zdAKtWxZEhbzqtuzCuSlmedjNOsk9YD60QhlNvqvkHLhLJiW1Pb9tLmzrKEqWiJ9SfYG9PglU2mx7mAVryENRjE3GHvfajCzk8b8u4rB0k3g45+6xbD4MmPyVCmKx0Te5Vw5xxkxwj0dONhZfhBHt6f/vSMKFyp261W1fLx43HayfjC0Fl9b8LosppbwNFeyvanht6PIN+y6qtDaeRs9dptfumvV/N+UD9ZPO6oR48nbEhmpyySZG0/voBBG0caIry8i/AtpDj8VsXCnTVisvKKIB/iOH4c1/DcLDJyDoR5SHq/o2hX4nKnpd7dbGpSVfiljFNBBrT3rD8h657wTbKpbFKPXQZDdrHQXG3GzATpKyHERLpNJbS2619umal8WWRZURwwzw0TJ805B25WZPmHt5OgyMqb9bgJo0ag2cULw9DKxgzhN5rkIQkG1eBxJqJD7dK7/3GFSgdcAQF9QoReviSPnJTfiYsKk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10070799003)(5023799004)(261009223027099003)(10067099003)(921020)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102130727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWlLZHV0R3p3UlhIYUppTVorek1FMms3aHQ5em12WTdCeXFmN2I4b2pCd3ZR?=
 =?utf-8?B?SGJTOXNGTS9ja3gydzlRVGMzRVIwTkY3V0hhdHJQL3cwY2dtRTQvUXk0MUkw?=
 =?utf-8?B?aC9sOTR5U3hYODkyU2xqa0JXbEZvbHBkNTd3aitBY1Z1djl4UmJqVHZNd3ZM?=
 =?utf-8?B?aEk0T1huV2lsVGhLWHJmNE8yRnA0ZnpBM0UyMGRjeGdzUmJIZVJGeHNsbUpO?=
 =?utf-8?B?Slpka3FXbW9tMGNrRGI0TVNmS3g2Mk5hYlJJaUl1SjRIeWhyKzAwbFNCdDlK?=
 =?utf-8?B?TU5XaGlwNUV6bXE2WU5UMDBRK3d3MVY4NXhlL0xvb3k3a3lQVG5Ha3MrcXE3?=
 =?utf-8?B?RXlUUnl4anl3VDVXdSt2R0tzSjFMaGN2d3dSUmtmTDYzYWRPbWtYZmFSQTF4?=
 =?utf-8?B?T1E0THFoQ28vZTBmUUF5RlFsTGc3a0Nab3pFZEVkSWN0N0psM3hmdVpwNEZo?=
 =?utf-8?B?Rm9kZTUvMjcxc1JjNlZabitZUTZ5bWFyUTdXRG5HN2l5Z05XQ0pZYTJDYUts?=
 =?utf-8?B?WGwzTzFlOWJ3REtmRlZMOW9QUkxjakJRYWQ3MitPcHRxZlAzL1pBdFNsOEVP?=
 =?utf-8?B?OUZNODBwbFdtSnRCYmJnRHEvU0VERXA4dlMzTThFZHpoLzl5dFdIT09NUjhP?=
 =?utf-8?B?WmpMRURMOC9GOG5mM3hjOUZwTmJ3elNYdG5GdnF5VnZ3L0lCSHRLaWU5ZXFz?=
 =?utf-8?B?VEVQNkZ5Z0J5NXBWS0hjMGV5eE1VWENsdHdnVjRNMnlMNldzMEFPNlZUWnFy?=
 =?utf-8?B?YmhSS3l4NkxCS0RZN0x2ejdyT2JDK3J1RnR0OFprWVpFTWpOZlE2SXVtMnY5?=
 =?utf-8?B?Vnc1ME5rOXlLRVFWWmtEeEZ0d0I3ZGEvRzBXcVhEVUQwTlNINmR4OWp0dGNi?=
 =?utf-8?B?Q0VncklXL3NuNFlaMFNzYXpRd3BwWnduRzAzZ1V1NFVMc0N4RFB0bGFGU3lk?=
 =?utf-8?B?MmZqSmJqQTdDZDQ1L0d3eC9Cbi9Ba2pmTE1zTml6clE5cldaa0M4STdDbWw1?=
 =?utf-8?B?MHAxRnh2dWtsMG9CNWxMSER1eUE1aU5WNGhqS0ZJQjYzcXBJOWNwOWxvSFVp?=
 =?utf-8?B?bGVmd1FWQUhWb1BGbmFmREh2ZU5JM24xcktJMkZjRlN5RHZXZFRlY21QeFBm?=
 =?utf-8?B?Zm43YzBOMUFkZzFsVldkRGhaQUdwc3hJUWUwUXY2U2hsNFNDQnkybUlNNnB0?=
 =?utf-8?B?cVpDbTVKQlpxc25OcW9FTUpGVit5NFdqWlZLRnhxRFRYQ0FiVG1nVks5YUdi?=
 =?utf-8?B?dmpnMjZSTTJ0SlZEZEdSRE56Y1hZS0Y4WStoOE5ETjExdEw0cnRvOTRjYVJ2?=
 =?utf-8?B?czdyUCt3V29MeVVHem52Q21GcldUd20zT2pEUmxUb3AzWkdIcGkxcGg5R3Zq?=
 =?utf-8?B?d0RKZjNjd3QzakgwQXpUT0dIa09tSnVCdTY5K2xHNDg4VDhWeGF2bWg3VWZU?=
 =?utf-8?B?dDE4TkRGK1grdjNjbXNPcnIrOE9IOUxIVmpZeVY2V1RaYnIySXhXZXZVSWd3?=
 =?utf-8?B?SjRlZW9zeGtJaERtQ2o0WE5JS3Urc1YrQzZnelRYRURjdi84a0NCVUFlZ203?=
 =?utf-8?B?OXlDMm94aHpUYjNZVExVZmhvdHBDVWljVFZpUGQ0Ryt1ZHZzSHpWUzl5VXoy?=
 =?utf-8?B?TmtVNXdzYWMvY1d3ZThoeWV3Rnh3QWhiQXNhZGh1Ykd1VDg4dDdObDNwY2N1?=
 =?utf-8?B?M1l3eHdyU3hZMUg3RHJrMU4yeVBlc05sNjltYWhadEtVZUt5N0ZNSDRhSVdP?=
 =?utf-8?B?QlN3UG9zeXRVZnMvUVk3bHFKZ0xjd3JQM1BzYWZ3RUFQSnFuNFNJV2IwekpO?=
 =?utf-8?B?ZEYzM0xCbXNXK3NvSEd0ZzBmaHQyYWF0NEcyT2tzQWdtdHNFUWJwNEI0RVAx?=
 =?utf-8?B?dDBYS3BlYjg2R1Z0VjNZRktvYW91dzBzWGE0blBRUlh0NXRBSk5seG9NVHNQ?=
 =?utf-8?B?TUwyUDMvTTFGOXJadC9ZVlNXYWNDVlVON0hEVzJ2TlJ1ZjFLdnJMMkNPb1dn?=
 =?utf-8?B?NzB4eThnSS9XdHZFRWJ2QVd6RDV0RGNQSEs1SVNtTUhTcHU5Z0VsVDMwVjBU?=
 =?utf-8?B?T3Zyb25xNkxpWDFEMHVueXJFVmMvelIrMlZ1UVZiVFRoTWgxVkFNOWZiOEdI?=
 =?utf-8?B?OFlOa1daeU83a0MvK013aFFQY1pQdkVDRHRuNUJkNXc2RU9nbFM2VFpzcm1R?=
 =?utf-8?B?c0pCRGYvZ2ZVR08wdHpBNnIwbDBuRVgyTDBnTitNemsycDVabVc4cFVJWkpk?=
 =?utf-8?B?THY1cUlSaGJ3SGVaV2pLMUtsamtkbVVSbkxxVXhQUkpXdkJYc2VCSVg2VEYr?=
 =?utf-8?B?blJJMGhnNzYzK0tWV0tiWVlvb2s0VEY3Mkl0cmJ3SGYwUit1enpCdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 3996c614-98d4-48fb-e06e-08df515631ec
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:57:55.8161
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WLbEF2Xn1jULoakbhqEjIswNjXXh2LTphYOKn4HaolvRdcl/2Ts1crjRic2v9+u/floBQUUadOdyd6msaXWcoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB7377

Rust's declarative macro scoping rule is confusing because it was
historically purely textual scoped and the path-based scoping is added as
an afterthought.

`#[macro_export]` will make the macro available for use outside the crate,
but it also adds the macro to the root of crate. This has the issue where
it prevents us from cleanly put things in modules where they belong. Macro
2.0 is supposed to address this issue, but currently it seems that we are
unlikely to get macro 2.0 any time soon.

There is a way to approximate the scoping -- hide the macro from the crate
root using `#[doc(hidden)]`, and then re-export the macro from where they
are supposed to appear, and undo the `#[doc(hidden)]` with
`#[doc(inline)]`. We have used this approach for a few macros already.
This is not fully bullet-proof; users can still reference the items from
crate root, as it is hidden from documentation but is still present in name
resolution.

Introduce a macro `#[macro_export_scoped]`, that implements the above
trick, so people can create new properly-scoped macros easily. Also, adopt
a solution where we assign the macros non-guessable names, and then just
re-export them under intended name. This removes the possibility of
using the macro from incorrect path unintentionally.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
Changes in v2:
- Rebased against rust-next, re-introduced the file() helper
- Keep cfgs on macro (Sashiko)
- Fixed more newly introduced macro usage from root
- Link to v1: https://patch.msgid.link/20260811-macro_export_scoped-v1-0-e7782b102819@garyguo.net

---
Gary Guo (4):
      rust: macros: add `#[macro_export_scoped]`
      rust: build_assert: remove macros from crate root
      rust: list: convert to use `#[macro_export_scoped]`
      rust: io: convert to use `#[macro_export_scoped]`

 rust/kernel/build_assert.rs            | 24 +++++----------
 rust/kernel/configfs.rs                |  4 +--
 rust/kernel/firmware.rs                |  4 +--
 rust/kernel/io.rs                      | 31 ++++++++-----------
 rust/kernel/list/arc.rs                |  4 +--
 rust/kernel/list/arc_field.rs          |  4 +--
 rust/kernel/list/impl_list_item_mod.rs | 14 +++------
 rust/kernel/num/casts.rs               |  6 ++--
 rust/kernel/pci/cap.rs                 |  4 +--
 rust/kernel/ptr.rs                     |  8 ++---
 rust/kernel/sync/atomic.rs             |  2 +-
 rust/kernel/time.rs                    |  4 ++-
 rust/macros/helpers.rs                 | 16 ++++++++++
 rust/macros/lib.rs                     | 28 +++++++++++++++++
 rust/macros/macro_export_scoped.rs     | 56 ++++++++++++++++++++++++++++++++++
 scripts/Kconfig.toolchain              |  3 ++
 scripts/generate_rust_analyzer.py      |  1 +
 17 files changed, 145 insertions(+), 68 deletions(-)
---
base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
change-id: 20260811-macro_export_scoped-5ce38b5db968

Best regards,
--  
Gary Guo <gary@garyguo.net>

