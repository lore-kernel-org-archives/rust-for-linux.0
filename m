Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132816;
	b=P0UngRB7kaRhEa69HiBPegxDAjhVg7SesvP4EXHgsb6IKad04vmAyICAbPgqXGMht9iE
	 Rn1aK87LdM95LMb59nj/7Vgb+6wwPs6Y7ke6gWUHO8PiudylGYQL9bqNVns/RJAyPORsU
	 EgeZA/KAbMAbF8hmtRPJkHQ1JAHfz1ykhAe4WKQhG4x0VaJxKWbZ/jyhJakbqbubohBxA
	 sk/1zN6V4SZwNeecfvEr+NTxFaw/a0d2i7abuEXfe3A3bQqjCuXx8mlnazzcXsDazjJV6
	 NWxPZ/GGBcnreZfkUehUSh2s4ZcgyKsdjkzzX+K7hUtCjjKhgRrsRRoWrEoo8ztU/6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132816;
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
	bh=FvW6UL7KeZiv6xWZtpXmttINkz9u7hrqaOgh0IhWoJ4=;
	b=AWupfKhPQrxOw7U4ejfBzZS90RHriMogrekCI0wtQEk+hG6HkSib8IkgnBQmMr6630lG
	 KiTBeaVHm7+6CsX2kpJq8gHejWGOjo5OCWIGfbSCxpXxQy1QJle3SfqjlbZQOVx4GAaGV
	 K/rkcLEYlWpM5/S5qjRK9bo4C5nq4Qv5zy+F2hg9Lt3IiqGXSa2mordQd3HW0QpzF0s/l
	 qHLAnuoh06/IH0KjA6tkDu9KxjFjPCDB+e8b4wPtDgcGvWByO7DUj+W2obuCjMffpPOkE
	 Sj5q6RFWqHWpzXwK1bQgQja4LPZ1CfQSHOCTKmD/4zUmPW/GmzFoWyenrBNDQv2yhaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b="NHre/Mbo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.135
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022135.outbound.protection.outlook.com [52.101.101.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAD6606A327;
	Tue,  1 Dec 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAD6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=NHre/Mbo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ezszaWfdm7hK3ZXziosyyuyEPulhTrzf0kN4cvhtkD4WXo7UGlftnW2noTCrFF6b+PZmXYMydeiQ3OFmrgVGjQx6LUpUZiIaWMymAKvE6DokTyR9mw6ApjL6zuZ35/taqesz6U0573mXU/4uAGdzh8eIDFcMTZTIgOjv6o5yt417MD1aaZysZpNyYE3EIDjiHBaXvU/QvdeBl9iE/uCLuQLTftqG80NRc1QZsuo8WmVkGM3lUbU2mUzjzA+GqvM0I66pvb6ySOsqnEn6JKqIuy0qG+adEptt/um7fr5A0tMr6mOpfgq3JBlmRTfR9+HGxnoKemUpQ0lR6jO99tlOOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FvW6UL7KeZiv6xWZtpXmttINkz9u7hrqaOgh0IhWoJ4=;
 b=oq7J0HNihwcU/923LZwWJxc3QLOrWh5oFmqNhGPoPRZfWwTiyMrA6GS6x/tJnPrbli5WmhAlZaZfze0RqzXSNGwmJSTHW+S8pK4pKGsCySpYxI91SWrKzTA00N9I9PPSrClmYgAXlCg4fDrzLa/n8rwQ2jHmLURk0tjT86Ur9yTprgA855f2wT2BAwrRLgIHhJbUQd9LnSwHa7MshYMV7o6H2O9nnaIyTgo1WJJtaaF59Y2kOj2iHe/QHfr3nVDnN8uu4efEEB7xyJUtE7eefJSkTzujyIrwgcpOgWzQ3E08g0McendOHVgWdgy5vVrZofclzFREMIwQziQdA/BnFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FvW6UL7KeZiv6xWZtpXmttINkz9u7hrqaOgh0IhWoJ4=;
 b=NHre/Mbom9UeoM5v9xDIcom6Sj5tWk7q5B6vwcMlWy+QM3WX6OmfPzRhBITMrHAGjTmvdkMGT8SYd1oNNTN5EkGqLb8w1S9Ygq6AA+MzYLpZUYzLMx+ndjtkuaihYg0oFMa74xerci568Z9aPjZ6kQNj1S0sUFayH56JOVSxoAs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO4P265MB6998.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:34d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:46:49 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:46:48 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 13:46:47 +0000
Message-Id: <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
Subject: Re: [PATCH] rust: rbtree: remove redundant comparison in
 find_best_match
From: "Gary Guo" <gary@garyguo.net>
To: "Joel Fernandes" <jfern@kernel.org>, <linux-kernel@vger.kernel.org>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: <rust-for-linux@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261121131618.909529-1-jfern@kernel.org>
In-Reply-To: <20261121131618.909529-1-jfern@kernel.org>
X-ClientProxiedBy: LO4P265CA0017.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ad::15) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO4P265MB6998:EE_
X-MS-Office365-Filtering-Correlation-Id: ee993d60-80a4-4ca2-9d72-08df4fb18bec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|6133799003|921020|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	fZi7Co384sj/VrOC9ZsPuGa1DDXzJv/d4j813BsvTxZtV88+Pu2RyxVUOwJG5IberfCmoJaSreE2Fr57JlbiqA0s/ERIEdaRPZ4hNHSvspt1vtYX1NX4y7tyPbaMipfFG1dpbaYtiwZkJYL6ZDWZYSmbkqoKZxOZtBtPUJoJqc0Hi3PbmUOZfJB2PLFP/xTDdYda32l10IlBd35ff935yFKD0xOuJHiH2/A4bKxJGTCw3MGxeUITldO53N4vE2RyvxPHqeroME+VwJ0e7YwIGhoxb05jvfQEz6pYPSX222nqTHe2yoMjFer0rMGkf32/hopTvL7Ht21oSQL0RpHUqeo3tnLrGeQljFaKcTnsnWH406Z91zkkY3Dx23Gr5mxu0flLY1CN6NbqPHcFkdD6uyoYygpMNpfLbmnhSIvYKFkgYW4xL16K0ITkz+FportKLEK1hMmYNTsjK1h+cbbe1tnKQwxwOL0z7WB/Ka1YUVzp6u0FGkFAG/91u/mCdNUbDyNOz4M1QYuMXiw+/RUFf5XXvX4jyk4J3Z4E4G+jNJgVCtAH4db3adkqCGPJ2tHlDC8ryJdJ/X06kAyapS/mOAu2GHPXzwYnKdIYjQGSpZGyY3WIkVVGe6UI42qXWSmc2iNsm23XXgwGadcqw3HOmQZOJAXpaVXsYHkLhiIrqm2txmGnV63bX/X5rYubceWlx7TginoQmQgnfiyMEtx/Xw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(6133799003)(921020)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QmxwdWJQRnFpelRUTjJEQXhBdVE0clF5UitYOTcxdUVaTWtjYTJnaWozQWxz?=
 =?utf-8?B?a00xV1ZtaXVaSUdScmJ4ckN4SDZSNGNpL2ZVNS9SeE1obVV5ZWtQdmhBUFp0?=
 =?utf-8?B?N09TRVIvUEhHaUdCMjRzNFRhM1ROemNkdVYweHpkSGJ6VkVISEpqRU5WV09m?=
 =?utf-8?B?M3JCSFhtSkVHS3k4M2M0U283RXF2Wld1M05iTWdlWVZNZmlZMlo1T2tPT0Rk?=
 =?utf-8?B?TUkrZTNZcGpCdWVnS004aWdqZ2NzS05iNnNuYnZ0TjJaWmZXbHgwK2w2dngv?=
 =?utf-8?B?OWZQUlRFN1RpVEp5OGVCQjBNbVpyV1VGZ1hjd2JZRkVTRUc0aW90V0t5cHhR?=
 =?utf-8?B?NGNPZ1F3NDNxTzFBMXZ2NU94N014RGpEQjRBRENHazlNcVczN3hKTFo2Y3Q0?=
 =?utf-8?B?b04wSlNWMjUwRklGRVl4bUx3NWxMdlU0RWNMN2JRMWVGSlBOQ2RqdkxQNytv?=
 =?utf-8?B?MmQzOGd6cjRTVkdnY0pERWhWL0cxRWdObnpaRmdiUmE2NnAyZnZ2VTF3ZnZI?=
 =?utf-8?B?Nm9RQkdUVlRwa0RCZ2pSUGZWUmhWbzZsVkhFVHJET2hrS01XSjB5U2pMdVUz?=
 =?utf-8?B?SW82VEZYT0w5NVBRak9ra3Vaa0hGeFprc1o2aFF2QU9aVS9IVmtZY3FCSDNR?=
 =?utf-8?B?YVNGZDVXQnhOaTF1b3c2dWhtT3E0UkJQOTluWFNnUzFvaE02UXBiOWRkNEo2?=
 =?utf-8?B?RUpReldlSW9kOUhSZVpSb1E5VXk5S0JRTG1lRHpVRzdLSkNRVWwxdGgxa2xq?=
 =?utf-8?B?TFU5dDE2ZEdleTB5RGJ3VWljK05TZi9DOWMvRVdJV2h4TlRpKzlMSDd2YkNW?=
 =?utf-8?B?QTFkSVAyWU5OaVVnM1FMUXRZRWo1ak91MHdFMzFQaEJ1a3B4SnpHQTNBaXNP?=
 =?utf-8?B?aDYvWjRSZ2dIOEVXZFRuNDduaXNZMWpoK1hodHJaS3E0Q0JvaXJ4RTZwNjZ4?=
 =?utf-8?B?Z3duNnUvS1M1WFlUek1oUUlWWXdxRC9ESFEvZDhrc2pGazZzS3lMemJiUVFr?=
 =?utf-8?B?eWtKbkQ4YjkrQWdmVm5JSjdSb3hKY05GaGJTRWFLMUEyd0h6TzljRmo3Y3Ix?=
 =?utf-8?B?TW1XK0wyZkplbHRuOHFMTWhwVnkyTFg5YTJnaHpJZWtTV1V1N0ZZcXRTSVhJ?=
 =?utf-8?B?L1IwZ0ZGYlpoWUJxTDdxU1BnWG5Gb0lEN2JPY295ci9KS3JCMUFQVGt4S3BD?=
 =?utf-8?B?WEcyUmxwUUhVWjRSUk9hRGVKckNSd1FnczJOcUE2RWJrWXpzMFdsb08zK0lF?=
 =?utf-8?B?ODNMWnMwR3NGQXh6dkRtdzVzTXlFdWdva0FHMDhFWC9qdGFDS0FHV3NaNnRz?=
 =?utf-8?B?Q2djTFRaRkNPdjVWYktNa0ZkWmpuZnBKRjVhV3p1TlhPbnNNcGFOek91WlNX?=
 =?utf-8?B?VG8vMU1QU1Q1WHYxdmV5azRMek5ZaCt4c2tGc2J6MnlHVyt5a1A1Qjc2K1No?=
 =?utf-8?B?aDhTbTBlS1dENTVBQnlXamMzM0IwcE5XNUtyR2c5cUVjVERpUStaZDVTRjVL?=
 =?utf-8?B?blgrRFVsOEsvYWNJeGFIM1N3aC9VOCtFcmt2ZXhiNkUwbzgraXRsdHNZUGFD?=
 =?utf-8?B?UFJNMW5LVnZEN2ZjWk5Qc0E3YW1LaysyTjZrOXhOVmVNSXBoSTN4NVZlWGxv?=
 =?utf-8?B?c20zZmxJdTRtOUN2RnU2eVlVd2REdHJXLzJudU4zOVFPS01CNElFV0VSZHk0?=
 =?utf-8?B?SUFvRDNQUjl1dEw0RENPREhyRVV4YmFHYnNjQyszbFpGYXpBS3d3ZTRndDdr?=
 =?utf-8?B?M29PcGNqdGpPdkxxSlZIVU41ODJmZkE4eFVGREgvVTZ4T1p5RmpnZXhxSWF6?=
 =?utf-8?B?TS9MRFZSQmtvVy9kc1hHRE5RbVZPeWY1MXQycmNBczhJNnNodEFnSlcwNU9J?=
 =?utf-8?B?QjFUQXYrdXlES09WdTJEcElwWi8yQWZmcTZhRXhuampkOVVFM1pQSXVuNDBa?=
 =?utf-8?B?bHowMmF5R0VmRVR1SFg3Ui9MZ2MwMUJ1Mi9LYlR3U1lTNHUzRFl6cEs4WVRC?=
 =?utf-8?B?ZG1ubU9KODIxVmNuQUxzMnlCMXZJV1JoT3haVVF2N2ZHTTZ4bUYrYVdXWmlm?=
 =?utf-8?B?QXM1OXVxeVNVcXk0TU1DMG5QOUFxNEVlblJJMlhMUmgwbmFEdk1rYWF3VVdT?=
 =?utf-8?B?VllLVmNuZUhEcXpHcVF0OG1vSFBxQ2prc29OdHQ4TFphQ0VLSXkydXVkVmc2?=
 =?utf-8?B?eTNmaDdwd1ZxemdzelB6b1JpVGlDQ2pyb2ovekI5SU5CR09tL2h5UFhxZTEx?=
 =?utf-8?B?d2t3N0Y3akZ5SWxJcEV6VHo2OEcxUVNUVTdVb3hZMW0vaTViZ3ZDd2s1OVJi?=
 =?utf-8?B?dVRNSlBrNnc5bXpmclNhb0t3V0RGQld5L2dvK1NtSUpZM0JweHNqQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: ee993d60-80a4-4ca2-9d72-08df4fb18bec
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:46:48.7098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w8dSeL/Yu6Cq3vcyBPExLnfno8v5QJ8Ly1IyiLIR3hmic2HipXf2ddyWPeenuZTKbhtCTJVz48aFDJKpJ9cILw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO4P265MB6998

On Sat Nov 21, 2026 at 1:16 PM GMT, Joel Fernandes wrote:
> In the Less arm of find_best_match(), the current node was recorded as
> the best match only if its key was smaller than the key of the best
> match found so far. That test can never fail, so remove it. It saves a
> comparison and reduces lines of code.

Can you put an one line summary of the above as comment in the code?

Best,
Gary

>
> Signed-off-by: Joel Fernandes <jfern@kernel.org>
> ---
>  rust/kernel/rbtree.rs | 12 ++----------
>  1 file changed, 2 insertions(+), 10 deletions(-)
>
> diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
> index 6fbd579d4a43..5e64504d592e 100644
> --- a/rust/kernel/rbtree.rs
> +++ b/rust/kernel/rbtree.rs
> @@ -493,7 +493,6 @@ pub fn cursor_lower_bound(&self, key: &K) -> Option<C=
ursor<'_, K, V>>
> =20
>      fn find_best_match(&self, key: &K) -> Option<NonNull<bindings::rb_no=
de>> {
>          let mut node =3D self.root.rb_node;
> -        let mut best_key: Option<&K> =3D None;
>          let mut best_links: Option<NonNull<bindings::rb_node>> =3D None;
>          while !node.is_null() {
>              // SAFETY: By the type invariant of `Self`, all non-null `rb=
_node` pointers stored in `self`
> @@ -515,15 +514,8 @@ fn find_best_match(&self, key: &K) -> Option<NonNull=
<bindings::rb_node>> {
>                      node =3D node_ref.rb_right;
>                  }
>                  Ordering::Less =3D> {
> -                    let is_better_match =3D match best_key {
> -                        None =3D> true,
> -                        Some(best) =3D> best > this_key,
> -                    };
> -                    if is_better_match {
> -                        best_key =3D Some(this_key);
> -                        // SAFETY: `this` is a non-null node so it is va=
lid by the type invariants.
> -                        best_links =3D Some(unsafe { NonNull::new_unchec=
ked(&mut (*this).links) });
> -                    }
> +                    // SAFETY: `this` is a non-null node so it is valid =
by the type invariants.
> +                    best_links =3D Some(unsafe { NonNull::new_unchecked(=
&mut (*this).links) });
>                      node =3D node_ref.rb_left;
>                  }
>              };


