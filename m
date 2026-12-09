Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828332;
	b=HUJfqNROVfZ75Rd5qbBUeaFXyrz5P5NjnjWz+iX1VQoiwUkkq9KRJeO0bmlSwx1Jdzsr
	 h4zZsN0v4aII2IujJC8W0bawh0eUb6zwIGgSH4xYqhFpwrxWRZco0r2aYyw22KicXgOa9
	 bCmq7Kh+8OWZxws9oiGnDwGx4Y/+iSa9yeS4TaZowHy3edkwJ2TwGW5JQ5L3c04K03vlk
	 T4rA3wny+0dVA8tZQCd0uFM9OFukU/ZK3kc2ccdzVL3iEa32QVCS1xuTSOMyXPhA07iSt
	 ElIlRXfwFlC+4qFsrUOC8+mSYfFJhsfn9g67OTgAYgLt32d+BoShRkC1IG2of1KD5zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828332;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=2W3kO4gE6d6xzo1Vnb8mv1RRc4AEM2ksetB9S/4WMVE=;
	b=mQ+sX4MDZQjmQsv5ok0VLh9DQD6/jPboZYfn7fQqdLbmA/meabXydjPSwxWOVxE9yo4V
	 oXst7AJtn276rNa/3yoY2UPxDhguKsA3aX8av0HlF4dLc8bPXe0QUjjBqCyM+4j48hHKs
	 J5MBlTC1AiDl57UtSmdnYUahbMGSFR1R6xEoRk4VGYl99uosDMxijREeoCul+mhV4xNOw
	 tflwBRF2J4yEQB1pBUclkcNw/8CEITVfpdmIjJSvnXRqwpZeYSGLW5LPNto9Fk/ItWkbR
	 C9T2ESgCoAiiRf9uhSTxW92y2LWZC5bjIwRTUT4+pX6rj0vP/YQAXa2srF/t0d3gFFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=mxhse0jE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.137
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020137.outbound.protection.outlook.com [52.101.195.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D540606A31D;
	Wed,  9 Dec 2026 14:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D540606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=mxhse0jE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mj1FsIjg+RXeFt8bdoOtl2cbLcpzk1Rra5NRwI2SG7xhubUR0OIy91eWXtMdvuSIj1BfNaB49/GV5ok06bVH5mbaE5VHGP6Zy32TJkKq/jMgnXDdnGjUnhjbd8uZeQVy4FNw3BGiEdoVQ07AiPumBCUmLDxl1EInXFUiPLJ4D2W9KOfytlSE8xHd1ZNfGByT2EUY317If86OacnUFyaUnQWYTkrYYhuNqtlpndb1omNI5HWE8D5b9Ia1MzaSqtaJkrGFAF7iLaFcKCLi2VPDets/gNqo4aGfnACglnxcEzAA4oSh+7Gh4P6ra2ZwlCzdaTAAFsUy5cBff/AxSqYzyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2W3kO4gE6d6xzo1Vnb8mv1RRc4AEM2ksetB9S/4WMVE=;
 b=O/8Ou2dX457Y14Tdvm4eSh7gyBmB4rlMp9X1zrb6Lz+FjDqPjlAHx0rOLVlOdb2mkH3lqqs+0KInEwuDiuRrOLnMecmXI/GkWhqBwc9ke2ZrUIeMu/+2UxPB/99rT0G54zLAAYVHeGqvITgUDC7nyc4mfLUVeQAhODtVFnXbSyTwBC0mqEKt4FE4X3UXtACvEkVHsj+yt46kOPwJ+ob8A0BNCtcyS99Zy31TcbH/zZHwa3bEFiuc0zyIPYlOUEe6bJE1TJa+O0ij+yonm8NgJZQlqPWmyIPlv6U/Wl7pm/hsgwEnt3CbluZ7sEPb2uYjyVM5x676xOJZaFnGBMxSTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2W3kO4gE6d6xzo1Vnb8mv1RRc4AEM2ksetB9S/4WMVE=;
 b=mxhse0jErqkNBHjBTmGAJrHWf33LNe1wE7c+DugdzHdPxPuMhr0/OAFWxoytobvE6osyTe4cE6Z4u6VV7YS3v7Cvm4oB8Hl+WQb5R7RovqtTneqOTX0Vf8u8Qgtd9bH33/59L6J5Q6GQWlSBVt60GUm1r/PhgqCOJPMcdSgE86U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB2279.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:75::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:58:49 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:58:48 +0000
From: Gary Guo <gary@garyguo.net>
To: Benno Lossin <lossin@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Gary Guo <gary@garyguo.net>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207181653.1574957-1-gary@garyguo.net>
References: <20261207181653.1574957-1-gary@garyguo.net>
Subject: Re: [PATCH 1/2] rust: pin-init: internal: add `new_bound` helper
Message-Id: <179682832832.2731081.17755117452145499466.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:58:48 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-ClientProxiedBy: LO2P265CA0493.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::18) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB2279:EE_
X-MS-Office365-Filtering-Correlation-Id: d00fb65d-4780-4666-4e48-08df5604ee39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|23010399003|366016|376014|1800799024|921020|10067099003|56012099006|261009223027099003|261022113327099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	YAa83YuCYHL6N6fNqd21sztmCA4x5oB/lylhtIMQet/keJ0DHH35WPNLBgD4w4X681fdNkE9rNPPLktYXHWno0BkAW+Qgugb2eUBaqHpaVDmijJyYB/wk/LvrEot3968v2SnjvS82GtO9mXlLFGBz51Sd/+HhveafXk1us2DQ9Zi1fU+pO+uCaF2aSSbSOMZKrreQmFDcparbVp8TG6tCKRMa5kc2NMIVUZjxPtBawJHV+yghYlRYsn114I2Y8hp5RQ4KlZUG3QAzaJqDT4Jq/jMRyYm/6Of+4tN9LxSp76jXLn/N92QIhWGxQIzu0yUB7wouUPqMK6KqbDM8FLY4v/SJK2/JFcDVVs+7dnj9zmDCLdWbN9ApLc8nvxRqdz4t38ClLZf89oOTaEs93fk9AN0o/I6el1ByTlB14owXXPoRmmIMnfLrsQLTn5CrsaS/VIAKIkp/IAN2FzZLoDJo324AtmIdSSEUyyoVVQn2daksVhwumMFpdrrXCbzhw8VU43YvKihjJZvP7SrhZ4N5MRSnbIYNDs9/Yx49Eu8eM4M86rsP8KOgXFzD4CGwQqZ4JIMPrIDuKwbCqjo7f7xYm2/8OqKZT4/pA7XfhQPURik+86uVmTOeHXgJbbWWxoM7ymKqTmdmTgWxvMUjqSw0HufULkye7tveY6ZY7vg8a08erGxll3f4EWZgWthBML1R3uMvtJOpXgF8Ev8U3a1Gw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(23010399003)(366016)(376014)(1800799024)(921020)(10067099003)(56012099006)(261009223027099003)(261022113327099003)(261026121527099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGR3MzdqK051aDJIc2JqQ1B6aGpVS1hjaWFhRHBYMVQ3SXl0MEtYNDBEUTZz?=
 =?utf-8?B?TlNCZS9QMDhrL1JveU9Yc0Y3YStZU3VTYzQ5c2o5N3VOMzFLU2V5K1JOMlI5?=
 =?utf-8?B?SkJIQXI5YTd2dUhzVVBLTXV3cUwyRnIvQkxrOVE1Z3grOXlQVzJ6Mm14VXRh?=
 =?utf-8?B?TWZRSXEzUGE1SUJDS0tXbE9jUlBkcENWVjVqTW92UFF4dzVKSGY3NTdBQkNM?=
 =?utf-8?B?b0x6bDJkZUVQby9jWlZWS1dibXFOQ0p5alNXSzZnM0tFZDhlS0dFc2lkdU9i?=
 =?utf-8?B?KzBMNENrWUk3Z1M2dU1pQzIvZ0dRMWd6MjZPTlc2SU1NQTV1N3RLRnJLeXF0?=
 =?utf-8?B?WGlzdHlnR2VwcVJuTEY1ZmpJWlJlQmU1WExZSWxRbWVjY0dDUktDZFkrMG5Z?=
 =?utf-8?B?MlMvV29MZCsrVTZPbjZOQUNjU1JzMkh5dll1YXREdmpJbjNvdkc0eWYwY3R5?=
 =?utf-8?B?UUlhdGFJK2VSb2pHb1k5TGZyNVlQa3VjWlZ5TjZjZ3hJZnUxTUV0cE9hVSs1?=
 =?utf-8?B?WnUzZTJMT3NJMjBHMVpwd1pJVnUxTDl0R2dDcDhiUUQzNGxTeXBDUVR3TVhT?=
 =?utf-8?B?NzJhOHFWNXJVWmhOYXBBblJmTGp0Ymc1TURwak05cFEzUkJuVnhGV3NNNmZU?=
 =?utf-8?B?TVErVFlSMXJMWE1qZTdIZVp5alhlOUFhUmtsQmZDTWtyVXgxYXp0Q0Flamha?=
 =?utf-8?B?MHYxbTk3UHRpRGlHZWxyZmNkY21KUjh2Y2xYZmI5SmgvZnJpcDEvdEd4MTNZ?=
 =?utf-8?B?QnA2NUVqZDZORGppZ0MyWnF1ZWZvY0ltTVM5RzR0Zm9ycEZ3RytuVTRmcVM4?=
 =?utf-8?B?ejUzdUtBWS9acEljdDM3UDA2d2V2aWVqSUpFQVR5eHVGTE5mL3Q0aUpRRTZa?=
 =?utf-8?B?cThKcFdDSC9yS3NMMndleGtOYndLM3prVkkzbzV3ODBlOTkzZ09YenIwb0Yr?=
 =?utf-8?B?dk13R1o1ZThDdjF6Ry9RVTZqcVNPMnErdkNHOHhyR3dLcWhJZkJ6K1AzaVpE?=
 =?utf-8?B?N0hsYzVpbWNzV3R0WFJsbmp0c2hpTURzZCtyRmJoOGZ2N0ZSaVg5cUsray9E?=
 =?utf-8?B?V1NISXN1MnFUZjUyOUo2WWFJaTNWcFVkWFo2WFUwV0JDTWlQQzM2Z1N3VElu?=
 =?utf-8?B?TEtQaG40aGpkNTFlMnRRRDQwUkFnUzNVd0l0ajJwVGptK2ZqbUpHM1F2MW1S?=
 =?utf-8?B?WEZZN2lDSXU0Ris4TUpoNTN4bWdMYTZZZEVwUUVwQk84czRENUh2ZmdXVCs5?=
 =?utf-8?B?U3MzemJqL3h0TnV3cnlJd09WZyt1OHpJVWVIRjlWUnpmaXRZQmludHBmRXZH?=
 =?utf-8?B?by9JZlNkTzFKSjR2ek45TE9pMGpGdE9hZkdXSjd0aFpTZGY0M296WGtVNTEw?=
 =?utf-8?B?ZTc2T3doeXAxQjh4SnBGT3VoR2JyWnRZbHd0RXpiZnRLS3JZNXdDa1ZvUDBi?=
 =?utf-8?B?VGptTERqRStFdGxoT0U5cytUbytxTU0ySzVpRVFUeThXR0ZIdTdoeVRPcE9K?=
 =?utf-8?B?d09RaGVMTkszR0xlVGlnMTBZb3Z0ZGNUdWs4ekN1NlZnS1JwZ0RJSEhoQ3I4?=
 =?utf-8?B?djEwWm9jUUswdlZBTnFNYkk5K1AxRDRTTml2eUtRclpZblFXaXZURzZsSFNm?=
 =?utf-8?B?WmhmU0MzQ2xsdG9ZZndBMkdaN1VURitPOXFoSFlsOTNhbFZHTFlzdDhjWmgz?=
 =?utf-8?B?elF6cEJLWkRndEpGanV6YnFTOTIvVWdBMFFkWi9ieXFCN1BOOUtIRmtDbklB?=
 =?utf-8?B?WUs3cTJ3cjZmalhPeDdETkh0OS9lcnM4MEp0OG5JcWUrOElRVVhkbnJpamNs?=
 =?utf-8?B?VlJIWjhsOVVxbTl5STllMTRpVGtmdDFBMFFaN2dSY3kxamJkRXpyLzNPRnkw?=
 =?utf-8?B?d3pGdEt1QUUzV2hZb1Y3M29vS0JaQ29CY1JVb0pjdS9maTZWWURkVjJXLzBW?=
 =?utf-8?B?UDhnL2ZsVXpoWGFMQ0dlZFQrQW1LcGtFemZmYXdJTG9WNy9zWXdFUVFTZFRJ?=
 =?utf-8?B?RXNzb3F5SFR3UDYxanFTSGhMYkF2ZkRBOXpCS0NCbnBYLzc4cmR3VlFPNy9j?=
 =?utf-8?B?Y2N5R2t3ZnluV1NRbnY0ZnRzT3BZeGNjaktYWXhkWEZLVG1kZWhzd3JRcU5T?=
 =?utf-8?B?eEJ4S05UZG1JM09aZjZJTmE5aGtQa1p5R0wrckV3S1VsanhKV1YyQzkrOXhM?=
 =?utf-8?B?VTJLSDBwZWFHaWhYbFJzU053WWVtN0dMcm5VRUlJaXVqMFk1aUZYemx0emFz?=
 =?utf-8?B?UWNtZElsRzBMZlBqUEJ1RE8wSEhPbG5sZ2hPZ1FNdXJabys3Q29FL25tWHZ2?=
 =?utf-8?B?Qmx1MVR1VlpRRDJUQkg2ZVlzMENVZG1vZlJTTEZUazBKSi9WSHFiQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: d00fb65d-4780-4666-4e48-08df5604ee39
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:58:48.7856
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dmmjiIRIQKB64Ic3gzzLhJaqeG1T3lmfKIlF5r6+YWPUADoeait9g2/y6VxwYKpZH3p66UHaAcan0rsteZIRZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB2279


On Mon, 07 Dec 2026 18:16:50 +0000, Gary Guo wrote:
> Constructing a new lifetime bound is a simple operation and we can save the
> print to token stream -> parsing round trip by just constructing the
> desired struct. Add a `new_bound` helper for doing this and convert
> existing places where `parse_quote!()` is used for this.

Applied, thanks!

[1/2] rust: pin-init: internal: add `new_bound` helper
      commit: d9a9d4008d2f50e05a39ad92988d239eaee0be5f
[2/2] rust: pin-init: internal: normalize bounds in generics
      commit: 98b967db628db1ecb25441201c47a8af608663d5

Best regards,
-- 
Gary Guo <gary@garyguo.net>

