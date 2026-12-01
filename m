Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796129269;
	b=KBa4+YdN2+vaR4iupJH5jCVRwqbjC9HaFsocIPIRdGlP33Uro2V7GzPeCJleRfOB8faI
	 d+2kJigdtMhraH5y6PUDu1LOxk8Ono1PXlr6oGRwst4hMI2wd5a7/2NeIac49TXGKmNSe
	 t7sIO1SYpgPIjalMANXrbQpCOTcKkIQUcNM5pLrUieTzUCWPzkCVTZVtK3hZHYbPD1mEP
	 3VI0ky3IDUWsxl53yrIH69dMlJeBFg0hwxgBOImP9R5aBA/KfwGUdfUi9tIL9/14R7u56
	 5sQlauEYSONTgSDi2QGwpjfUSMN022FLYyYAG7LO+eOzxqU0krmwPRQqxmZNnUo8XAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129269;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=da1V68RcwQW+WKcHpTFqWroXwsX6KMMMNWihEATxniw=;
	b=I71lZyb/YxKxsyn8gIfj6q/Qm9pBhQ/6+2JcYTJJKwZsmpB2Eq1S8ZtIqsMMmtWEx5gD
	 ba1ANAzzQoAKkCU1UAYCz4vH4FW3SdL2qHuhf6YA/iORW+5Jlb1ZDvemj7jmzSgo2IWo8
	 x53nAIY3Zx2ES7c5hSp1YKI4PqXn4wWBHa8qGaCps900SJPLUI9iLXG0Hd9tfIAop+dgu
	 KQ4sUN/YYE2IFbZd4Bl7c5v8DkK/mHbOw2aJe7nz9pfv3tgcdt02IXOc/wOzn3vZIkmrG
	 u4grYRN2i6TKS47shU7KQV8CMqBqa8icj2u7LqfCioWlaw4xmSOeUfoPAGMc6SomjcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=dizbzPy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.96
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020096.outbound.protection.outlook.com [52.101.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1079D606A689
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 12:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1079D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=dizbzPy6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ba4oGfJYCew5SWfZ0mIEIfPclkvPcquE7F/6Og0RrkLbaYEvIBp/fpEI2Z9QDtxH0Z6BXAplD/EYoge01O99uX8Jf7hbQqVkVxQwsEcI7M+HXqa8UNfgybsnDm9c6zdgH/MVCDoAAoh5yJa1EN3YoWAcosPWPQn9jYceIwt43sszFr4VyViC1psAk1GbAbcner35h6v+z/Z0ZQrjPQGBd2fcJXM3yb147pgRGXHmKziuaEfK/9/sxcaaKv2SPEMbtTGnGY4XukUKfRFN5GHJAFiacO+jZlNEslwfjG9agDPxdF2WTf9keuKzzZRJfUeOGPx8V3RtA23oKe3rHR0b0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=da1V68RcwQW+WKcHpTFqWroXwsX6KMMMNWihEATxniw=;
 b=VWf7NUM0lenVF//wOZnSC5U9u73XwpY2gfmPoYiNOpwh6CckkuCTQFCdKqRQOJGfykrWD3QShFRsFbgg1pJbeguTNR2Ng0uIXlncqeLD04BTWmmHKyTYQsKUC6aj+cyAgrv5MGFWPsV3vTj5ECaxVdv2ggwUKNgg4BprtbQvTr2MLPwwNUIYnaIQZt4vkA740vxy30aoOD+2zrX1fmATzpGHqGMxhzkJhjCPAyiQfbhvgrhq9yLNioDgGOOSfiLht7y2bIEJWZkT7SD7hqSlO6nPUjf8oPcQSA5xcZxdg4pf8WW1kHf1OMfUCMgvgDfGDRPfZ++BIkQ1CouR4BbgZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=da1V68RcwQW+WKcHpTFqWroXwsX6KMMMNWihEATxniw=;
 b=dizbzPy6LqKbgTqYCjggrXa5kwiPyZddw130zTwc4udTIITxeD1J0yPS6X51D3iJrrSYT0ivkdOhEleTwZ6nuKZgtNxl4RxO139rPUAwwPhZ9gLxO7uclXQHsWDd4m78EGfLsr0sI9gGBFLBcPK488q296fG9PH1qIzcJpO74f4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6611.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1ef::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 12:47:41 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:47:41 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 12:47:40 +0000
Message-Id: <DN9EON332NQD.1FXSQA8GSUFCT@garyguo.net>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <lossin@kernel.org>,
 <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v1 1/2] rust: bug: make warn_flags! take a once flag
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <aliceryhl@google.com>,
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261130230914.739923-1-tomo@flapping.org>
 <20261130230914.739923-2-tomo@flapping.org>
In-Reply-To: <20261130230914.739923-2-tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0030.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::17) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB6611:EE_
X-MS-Office365-Filtering-Correlation-Id: de0dfaae-8427-4387-4978-08df4fa9495d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102130727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223327099003|261009221727099003|261009223027099003|261009220027099003|261009221227099003|18002099003|22082099003|4143699003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	sMgdGdyJgNR95XDiY1QpyfC03Ys99j9ylHhgpfAD2qDw80TxcJp35gR//A9KGZvHubh1kiMHbFC04u08IUmdPYuebmK8aGQ+6oGReq6157y0hbf9zwJhqb1rDm8bcLVQ1U3CCfzwnhxXa3TyUJ5YEXUrbsh3B8iuckVg1oOqVIPyqgmYhoDHqwwVAS311RseEeJyK12bX0m0qX2A1L+vfuGhtLsrUj2JrzX3fXZ8LDSLEw/rHhri03ZQF2VoiXJlfjXSyauIwSacd8HEhjhhTP+7Igx5XrJ24F4jzit57mUQ2ZzW3oTxHcwuogxBnOyYlquYc1iHJzrC7V58oIELx42TdEHzBvxZlvUQ1riXrmWxEZsZXfT1SmP1we6mLwJj7OrT/h0NB4wFzh6ctQoKWr1FnRPLvfLSW1RGhk42uxme7y/CgEtkU0VVNe7Csa/9EvH8PHjJ/UV+BosAwzIAzBsB8baqLMeMSTqBwkVXYUQ04yGlNR+mAobS06mhNtSB7CC7ECVF+3gkqxG+kpzDMFOiqHsgKXQ1FLo9/D7tZbfwJY4aPsYNSqoJVmeTd2VZs26suxiMJ0M9JC/6fyz1O/xgUvX3kypic38zmOi9iwtmMC0gA/OAAvvEq19dygdGhKagMTh/S7UtesVx20MPSu0B9wFka0QCS8w9EkDxJHg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102130727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(261009221227099003)(18002099003)(22082099003)(4143699003)(5023799004)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a0x4eVlEbkQ1V3ZFZ3NINGEyQTBtV2RGbWdpVDhJbTAxM3RRS3htWURha2hN?=
 =?utf-8?B?M1hBdDdRTnk2TkFaaUFhOFpEQXNqcHRkKzA3MmE5TzFFUmNCbW44bkNiMVFP?=
 =?utf-8?B?MGxaS2Z3UDFIM2pYYkt3OE1DNFVxeldEaHc2d2o3eVBUWjJpaFN0aHRHWnZz?=
 =?utf-8?B?RG9BV2tYRFNLV0o0a05HWTVKWHFWOFVYR2JYVXp6b28rM1B2WjMwV1hia25M?=
 =?utf-8?B?WXlvdmR4RTNhQ3Z6QjNWZFYzbisrMmY0RFdLWExVNzBNdGFpS3pMa284aDNn?=
 =?utf-8?B?TXlKZ0dYWnNVbi83NHVLb2ZWOHdBY3Y1NjJQM00vOVpXYjJtQVVaMkxlS3NE?=
 =?utf-8?B?U05VbG1hemRyQlM1Ykt2cmNKV3I3c3lvVWo4cXNHeFlDQmJkSkVadytEOEcr?=
 =?utf-8?B?WHZqUEI1ajUyWlQzZncxNnZoNzNUa1U5SGcybktaU2orR1ZUbWFYY1ljeUd3?=
 =?utf-8?B?QWZWRS92MVoyYjhvS3pGR1N2RXRtSGZwQzZWekpUOFJHN2JaZitDT3VGL1c5?=
 =?utf-8?B?NnJGL0ZpWU5UWDdFT1RRbFY0dUFaUHpUSjJrL2JnNWVlQWxpczJudmR2elRQ?=
 =?utf-8?B?eXZSTE0wZ3pPcGcvUEJHd0JJcWlZbDRVR0cwK09WbDNwaDIyZ1NVMEJMTWhF?=
 =?utf-8?B?bHBnNFlhT1JNT0tmNHpscTVEWXllUXJQbTVFN3pWWDFESWozb3A5Ym4wNTBM?=
 =?utf-8?B?bEtrclpFNGo2bUswMVo2b0ZwMS94YnVoRllndDFuVjcyVnlnWktta0dDcmdi?=
 =?utf-8?B?bFYxSmxWNmtVM2ZaRVZJaEY3YWo4dHpRZ0VGTEFWYnJwbHFwZnl6dW84V3Jo?=
 =?utf-8?B?dEMzcTV5Q2Ezd09EMDJyNVllbzhuY3o5ajl6aitMbHZBM21YUG9hRm1NV2Fv?=
 =?utf-8?B?LzJSYy9BQklNb01hSkFidjZkTDVWTXBYS2hMUFRacnBSTEZoL09nZnpabkND?=
 =?utf-8?B?b0gwYWF4NGtKYXphVmY3dXd1L0ZEOU9aMXhzdTk3aVNjck1SQkxLQ0pqUGtF?=
 =?utf-8?B?N1g4UFQxNGxVRFBFN3M0eGtHcEJHOHdJdXptQkd4L1dYellrS25rVnp2ZkxF?=
 =?utf-8?B?M2gybERjWlBldmpjMEtRVWwyWkpTR1dnS3IvT3dKdVQrV1JuSm9Cbm8wbzlk?=
 =?utf-8?B?Wkc0K092Q05vWVBhdnRRN1htRnZLd0hkUHRSODRtQWdGUUpNUmJNWTJubU5L?=
 =?utf-8?B?UjdET0dIVFIyUmpBNEZNbGNUbU1MZzU2RjZGM0lDNUpVczFqNXBwUDI3R3dr?=
 =?utf-8?B?WUhnVmZxanZZaStwWmc5aXlBT3NmSHdZQncvbG80MFYwUjcwb3d6ZXlGa2gv?=
 =?utf-8?B?YmFKdlVXTk9EQjhsUFdoZ0hOd0xpdWdacnQ4WWhRV2tZTlZoMFBLVTd1ZGY2?=
 =?utf-8?B?Nmo1SVN3U0tjUGxrRFIzZVBVM2JWMWJDSzVBOVA1M1R1QkxNYjFZNWdNenpQ?=
 =?utf-8?B?bnc3YjExTmIxTlUzdUErZ25IeDFMY3RrU21VY2l5K0hmSm9EVHZsUHVUbEVW?=
 =?utf-8?B?NERkNjltWU5jWVJ2c0FUa2ZpSldpVTdtNWRrN3pCVWl3QUs0MFJoek5ZRU4w?=
 =?utf-8?B?Y3JqbEl4dG9WRjd0RFE1RXhhcGJzZytjMVAzUU8rNmMydkx1Q25zTk9HeFNa?=
 =?utf-8?B?L3lDWFdIR2h1UjdPbmcreC9wQ3ZvM1NFUmdTVlRITW1BeWZrVTR5MjZzYStZ?=
 =?utf-8?B?elZyMXRQR3dIY0NzRGk3V0prNGI2OUR6RTZNUzVETmNGZURINHJyOW1TdkU1?=
 =?utf-8?B?QWY0dGV2SWhZS3Q0YTg3N05SdFVlYW0wcUtPU2Vpc1FBcWVnTGRYN1krWkZt?=
 =?utf-8?B?bVBQeXNiU0J3T2Nzd2RCdEMydlkwSU9mNzZEOUEzR0d6LzlLQXlSL21mbFFR?=
 =?utf-8?B?eHJqUEFxS2YxekVNR21VYzJRd0hHRlhpUlk4b1cwem5vZjNrY0FINm1xaHo3?=
 =?utf-8?B?VzBINCtZZlZ4SS9HR3hEUk9aZW5xd2NHUmhOTGtkWDYxL2R6K2RtZE9EMDds?=
 =?utf-8?B?clVTeWs4dW5GdExGR3EzZjREM2FQeU1ta1J2WFR1R0E2Tm9YaUpJeEI4SzZs?=
 =?utf-8?B?cWNoQ0prZG5ORTdXWW9mYlQyRUpCZTBPbnVEdDVKYmVzVHUxWnNXNzY5TjZG?=
 =?utf-8?B?VGt3MFVOVHNJNFp2alQ1UGxCNVRRcFg4VTQ4SGVKL2Q2eDRkZXBwT0UvZmFW?=
 =?utf-8?B?V1ZFaVQzWU4xQTkwaHZmWjZPa1ZVaGw5bmFJYjdhTEQybUVTQWp3dzRTS3lz?=
 =?utf-8?B?R3l0UTZoTzQrNXpyNnhVQ0tRaXc3S2NUWVZsOVRCemRQNjhMWEtyVkhKblV6?=
 =?utf-8?B?QzNNZmQ4UzJnNGJ5YjdwSXlKR2RTeVdnTXRLMGh3Mmk4RnN3VDNtQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: de0dfaae-8427-4387-4978-08df4fa9495d
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:47:41.0499
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wN8uBcelPQ0mAf6fCzxlIHtlpDjSIeJUqJ3cGwbZpyFDLzd8mFtBD4Lxa+y/G6dDsi0r0AqNKYqmoAGcjQh+mA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6611

On Mon Nov 30, 2026 at 11:09 PM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
>
> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>   bugflag_taint(), builds the flags.
>
> - On UML and ARM, use do_once_lite!, as C does with DO_ONCE_LITE_IF().
>   LoongArch uses it too, since Rust calls a C helper there. A
>   WARN_ON_ONCE() helper would share one once state among all Rust
>   callers.

I think it's better to spelt this out a bit. Something like "WARN_ON_ONCE"
cannot be defined as a C helper as doing so would cause ..." perhaps?

>
> warn_on! passes false, so its behavior does not change.
>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> ---
>  rust/kernel/bug.rs | 83 +++++++++++++++++++++++++++++-----------------
>  1 file changed, 52 insertions(+), 31 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..4c0120314cce 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -6,14 +6,28 @@
>  //!
>  //! C header: [`include/asm-generic/bug.h`](srctree/include/asm-generic/=
bug.h)
> =20
> +#[doc(hidden)]
> +#[cfg(not(testlib))]
> +#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
> +pub const fn warn_bugflags(once: bool) -> u32 {
> +    // Same as `BUGFLAG_WARNING | BUGFLAG_TAINT(TAINT_WARN)` in C.
> +    let flags =3D bindings::BUGFLAG_WARNING | (bindings::TAINT_WARN << 8=
);
> +
> +    if once {
> +        flags | bindings::BUGFLAG_ONCE
> +    } else {
> +        flags
> +    }
> +}
> +
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
>          const _FILE: &[u8] =3D $file.as_bytes();
>          // Plus one for null-terminator.
>          static FILE: [u8; _FILE.len() + 1] =3D {
> @@ -52,8 +66,8 @@ macro_rules! warn_flags {
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
> =20
>          if false {
>              _ =3D $file;
> @@ -82,23 +96,30 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, CONFIG_UML))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
> =20
> -        // SAFETY:
> -        // - The file name is a null-terminated string with `'static` li=
fetime.
> -        // - `TAINT_WARN` is a valid taint number.
> -        // - `fmt` can be NULL, and NULL is passed.
> -        unsafe {
> -            $crate::bindings::warn_slowpath_fmt(
> -                $crate::str::CStrExt::as_char_ptr($crate::c_str!(::core:=
:file!())),
> -                line!() as $crate::ffi::c_int,
> -                $crate::bindings::TAINT_WARN,
> -                ::core::ptr::null(),
> -            );
> +        let warn =3D || {
> +            // SAFETY:
> +            // - The file name is a null-terminated string with `'static=
` lifetime.
> +            // - `TAINT_WARN` is a valid taint number.
> +            // - `fmt` can be NULL, and NULL is passed.
> +            unsafe {
> +                $crate::bindings::warn_slowpath_fmt(
> +                    $crate::str::CStrExt::as_char_ptr($crate::c_str!(::c=
ore::file!())),
> +                    line!() as $crate::ffi::c_int,
> +                    $crate::bindings::TAINT_WARN,
> +                    ::core::ptr::null(),
> +                );
> +            }
> +        };
> +
> +        if $once {
> +            $crate::do_once_lite!(warn())
> +        } else {
> +            warn()
>          }
>      };
>  }
> @@ -108,14 +129,21 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, any(CONFIG_LOONGARCH, CONFIG_ARM)))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
> =20
> -        // SAFETY: It is always safe to call `WARN_ON()`.
> -        unsafe { $crate::bindings::WARN_ON(true) }
> +        let warn =3D || {
> +            // SAFETY: It is always safe to call `WARN_ON()`.
> +            unsafe { $crate::bindings::WARN_ON(true) };
> +        };
> +
> +        if $once {
> +            $crate::do_once_lite!(warn())

It feels to me that it's better to split this path. We shouldn't turn a
compile-time known value into an additional branch and rely on optimizer to=
 then
fold it out. Especially that the case here you will generate an additioanl
STATIC and rely on LLVM to figure out that it's unused and get removed.

It's better to just have a once-variant that expands to
`$crate::do_once_lite!(warn_flags!($file, $flags))` internally.

Best,
Gary

> +        } else {
> +            warn()
> +        }
>      };
>  }
> =20
> @@ -123,19 +151,14 @@ macro_rules! warn_flags {
>  #[doc(hidden)]
>  #[cfg(any(testlib, not(CONFIG_BUG)))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, $once:expr) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
> +            _ =3D $once;
>          }
>      };
>  }
> =20
> -#[doc(hidden)]
> -pub const fn bugflag_taint(value: u32) -> u32 {
> -    value << 8
> -}
> -
>  /// Report a warning if `cond` is true and return the condition's evalua=
tion result.
>  #[macro_export]
>  macro_rules! warn_on {
> @@ -148,9 +171,7 @@ macro_rules! warn_on {
>          const COND_STR: &str =3D file!();
> =20
>          if cond {
> -            const WARN_ON_FLAGS: u32 =3D $crate::bug::bugflag_taint($cra=
te::bindings::TAINT_WARN);
> -
> -            $crate::warn_flags!(COND_STR, WARN_ON_FLAGS);
> +            $crate::warn_flags!(COND_STR, false);
>          }
>          cond
>      }};


