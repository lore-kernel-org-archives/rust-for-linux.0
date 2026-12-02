Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217249;
	b=NyaKwr8LfKpwGHUYQJM6RZAAZFMICkAGj6tNo53UtgHhnzp0UNeIX+L9nUWC0nrp3OGw
	 mvxhKDKpOQKpkabP9aYiqftEQyOCcJ9kR3yv0cYKMSMQsg2i6L4EXFquqGOoeN1M6BYRN
	 CAOeKwH8kWcNBv5uEsjoDIa7STLCYd2J0htJI37XgBLI5aq5RylgtL2ash08TO2LeWOnZ
	 tPwUxWtymg+rTXME0gSTLanOL169ObglRf4CMGPI4vi5H93HCCJ1EYePJB1VYeHS0wTnW
	 oNzMV2dnFdyKoz/zVjdq6AIHm/W+mgx5N3F/bqG703dPCvcooiJBGJ0rw2X8jZzNAYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217249;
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
	bh=w59efZbRH/zntkIsYe1qdMQF708MFo3Zcd3e3fiiiU8=;
	b=4CHwmG5wFDWNFyRD8+b67FvmDLnAVqCo7rgfwIyKVSsf/znMjUsyxcuNimpckIRo8ref
	 aIcm4h+nfETW3+Sqlx8HNXThHgSF4W6jgv176m4/D98PxeXRjPuVWFZbTMDwYUjHjLo2d
	 /CPQBBVfbvxD9qa4yyuxcb4M4Xyz6Nyj9bzmThK9UsHycH+VtgqKEncR9ayF5oSOpqfTO
	 rJemfRSBrSXG8Dcqm01LtDpf9KU2ukTb7k/1vjfdsZmdlDUVk0BwLXfFAXGqFVOu0XOeN
	 nBdWHeCBIBisi1fca+9PXnsZ3o4Ce8QhMkgI75k5jTmaJFjtUPldNEG6Th8m2D5xrQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Szf6yl7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.74
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021074.outbound.protection.outlook.com [52.101.95.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FE2606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 13:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Szf6yl7t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A5qxAy4IYF9DmTweUVbNYP664QK0tGk6VX4Ik/EVmO6tDnIoPrjoXSeJH5QX8yuTx3vsmWlEAQ2dsGNehjdGe19VFjUTVz/lZ8Z6o0Pd+VZh0eYeC+dCp7eRu1Dm/1Q7/B1D5Oo+WoCN0J9qRjwco9hQwGAhHC5Z6mnFnSDLSaUn/yRv5nd4Jy4oFHaHNGEM2O4iLRj04/H52n05QIGhC+f32iXibq8F/QYVEBOoGvYs7qARp3FB8I6Vzdd4h28yM39y8045cDRm/QaejczaP8XPl2NiMBLtsyNDOKVTIMPwR2RiQP/K7q3ziIaCNHwREa22mqUHMxhD5QRDal6MNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w59efZbRH/zntkIsYe1qdMQF708MFo3Zcd3e3fiiiU8=;
 b=XxC+i7rUz0ubW163YRmZfIg3yppIfksri8vg3AbCkQE3pNzzdrZK9Uu+JFalFczZqOfcKdai+dF6wERNuz3UuyxuppwwyVjuE4Zk/aBimNv9INo4qnAJr0ZaK0x5CsVxnsAFJCuVFJopDpDn7CGDpNdQasA+WwQWulzFtLC6+qymxOF4V8gcyUeB1W7ek+8jLyZ5Ynow+uGsofW+96YpAV3I8KcaLjhMJfPGmQ/lvYesb1Sd4LJwZ2uw9x50GQ5kdH2ghZAiZRANrxnTPPZBkuLyyYr2JJPOZjAgztD/itPO971ptQajyFC/I0lM+48eyEVo2QUyjgAJzgXnFkCshw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w59efZbRH/zntkIsYe1qdMQF708MFo3Zcd3e3fiiiU8=;
 b=Szf6yl7tinQQ7YHvLl+ISnhzcQAYfaOPuv914upOMPAkVloWD/rXlP1Q1B/UTSONGvE0RrgBL/UqWEQNUzFftjZBlRjJycv7G1QFy2LoDn71NQCgfiJ/cQXA9AMyLUNN1C7np1KSXdsrYyoMGM5dLLh4VdZIXla82lg23YyJXw0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB3058.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:d1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:14:03 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:14:03 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:14:02 +0000
Message-Id: <DNA9VDOGX93P.30VU84MD3BFQQ@garyguo.net>
Cc: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>,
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
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Boming Kong"
 <michaelkongboming@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
 <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
 <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
 <DNA5EVEDY8IW.BGZ0ZA19MSJV@nvidia.com>
In-Reply-To: <DNA5EVEDY8IW.BGZ0ZA19MSJV@nvidia.com>
X-ClientProxiedBy: LO4P265CA0196.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:318::6) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB3058:EE_
X-MS-Office365-Filtering-Correlation-Id: e5f85aa5-a478-4683-889f-08df507622e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|5023799004|4143699003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	rt8LkPysFNgRgGhOtxRkTyUHVYvXGb8OY5M8K7irOc/VUiBEoMEuFRq1pXSbEKjorGKPVQ0St+Hh0zFRwF1z1+EHJ0K7B+6Ky+TFjluMNl6CoIdWwTCTYnBI3wZjlIo413/2HcAVLmi9y7TEnfaDLviumXQkop6GaJcIxuIrGcdii1Gzr/UM+tLrpTNX9+UJXPlXBs45k7bXmxXTbZZbb4phz9NycfuRcjqW16gXU4Xkc8kcgqd8Puosl2e4JvyRJpabEJE0BiH/fJwanmPmnnm3QEWl2DQbZukD1mTC+kpjS1nTOCGlvFaZAECBjKes75Kod02Hagjjvh7hF5VCxD+SdVt2odugAn+g9Cyjr01DAenKrJgLJG++dooaTPlo1shGu6CK86Eqtwfvdm4jKKj37qdWUHsV6Lqjc7eRb3uReTwBOdf6M2HJ2EEtRfDYsgIRXBGe23dQ2+ZUXlNnoLan7yc4cV2s9xFTqsTrqg4o3X2g9VLXjH4NZpaknPIhXZyHte/AHv2a+uHqzN0tlrpc+Janci8qW0qvtDSEF+XP76664P2QdtQoxugFMCRxtiATWCCFdgp6Een2yw/mk9XjGG5PmFOCSQN7nSLMF2eoHDScQBr+OuZFH9mnrcu/Kf59fh8giGENcVfQXLPIyNqNyxRDwd8yIGvCGC6HBGc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(5023799004)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N3JYTVNZVmtpeUdlU3J4Z0F2Tk0xZ2tsc1c2K2FnRlE0SGJtQmJHN0plQmF5?=
 =?utf-8?B?S2pPSVQvOVdOYmt2SndHZHB0MmlCc1ZXOCtjeVV0VnV6bUlCSURpSG9XeUtx?=
 =?utf-8?B?RUFrUWJ6bVhWb2xaZm9WcVlZTDRtNWlCaW9Uek4rMWQ2T1UrUU5JRFljb1dZ?=
 =?utf-8?B?d0FhSmE0MVN0YndabW10Rk1PVHJwakpmMU81amUxb1c2ckFEcnB5TFMrWm5Q?=
 =?utf-8?B?VGZYV2hBcHdIZ3JWWHZ2OExOcXJDbUErSlc1RlBtMFJvcWh5REJ4bkY1ZTcx?=
 =?utf-8?B?Vk5OZDFKTHdHS1VyOHljSXBUWEZFWEQ2MGtvSSs0b3VjRWM5ajBJbzRCWWFU?=
 =?utf-8?B?dFRtTldGTzRKYUNZbzUyb05tTWJmYXNaTFliMmNKQlpSQjhiTCtxUGFaMlVm?=
 =?utf-8?B?MW8wTVRkeHF6Ni9Ca3JtNW5iYkYwUWI0YnZSK1h2cHNUaThqVmNZbHNQWWx3?=
 =?utf-8?B?dWRwUEIzU05FNFVGMk8wTzdVZ2x1L0FXTnozNWhwYnJjMm1JVVAzU1pMUUli?=
 =?utf-8?B?MG90YjJwQngwaTFkY0E5dVN6ME9qdXIxME1SRHA2YWg4SVA0TFhUTWJCL0tD?=
 =?utf-8?B?ZzBVNGV1TVRMSHhQV0VPYVgrSlEzL2s3ZGtJVFZHMkV4ci9IZy9zMlRHS3dj?=
 =?utf-8?B?WUlKckNyZHAvUDdlVTNOMXRtaDE0K3RSdExvcm5rdDMxeTE4cnFYTXpLTHJl?=
 =?utf-8?B?TkpTcXBzVytyaTFRK2NnT1BtdGg0THBUTzcvZmRqMEVudzN5dFNHMVg1MVNm?=
 =?utf-8?B?OVZsNWhEaDhSVVFWTXlCMi9Ramt5bW05RXJZSitoOXQrU1VZSjdCUzFBOG9F?=
 =?utf-8?B?MWVhbVFSN1p1UHBYMHlCTnRSWXRWaXAvdTVSVkdGSGNHTFRLbk5Ld2dtS3l3?=
 =?utf-8?B?TFliNENLVHVVS0hQUVgyNVBiUCtwdXZKbjJPaFhnNVVicGs3YVcwTVI1T1R0?=
 =?utf-8?B?RHJpclFjNmVlOTYzQmZCVzFnMDlBSzNhcnJab3lMZ2IwTXN5K0RPM2libFFL?=
 =?utf-8?B?R0pIQTVkRUdYS0FudkNxVWxncndZTXFWbjJGbWlTQTRzMFBFOE82bVBkWVp1?=
 =?utf-8?B?R1JLSWpzSi9lMFQ0bkRZMnVsN25LL3NlOS9IQzVXWU5Wb3c5aElaN01jemJ5?=
 =?utf-8?B?NlcwaW4wL050YVhJK1dUZWxNSThlbHE0SERyWUFsNkx0V1lQdEtvS3lVWndy?=
 =?utf-8?B?aTRVUTllZzhnN0gzVzdTVWNTUE1xaFVxcWFwVVZYRjlHM0Rya1RQMTlacFB3?=
 =?utf-8?B?UHBEY1RSKzBTQitGMUFPbDBMcWNRcWhYS29SbEp0QjJ2VUFqNXRBQ1A2Ym4z?=
 =?utf-8?B?eHdoc0tmSnpVb2NpV0lvSTNJaHJWOUZpckRXeFNKdmduK05UNkFCNTZtZlZ1?=
 =?utf-8?B?aGdXUWxlZ2hIZlJvQVZZbVNLVkIvcGxKajk3QmRqMnY0czBRMzRSYlVxaXdO?=
 =?utf-8?B?ZUh5UjRZek5mRkd4a1hJN1o0VnZRalBtYXR2UmtaTTBpNGRZQ2orR21Oa21V?=
 =?utf-8?B?bkppYjcvTmlwZlVDZE51YWxGZkNJTDVMSHVpRTdRMHpxYXY2K2lWLy8wbkg3?=
 =?utf-8?B?Y0g3dmUybU1ydC9QT3ptQU5lTHJUSWtNR1VrUWdTVmtEZU5CUDA3T1pOUzZC?=
 =?utf-8?B?UzVQbVppZkxydkVPclE0SDhtVFdGNGxTRWo0eEdOcXJwcEVJcjlyU0wyOHB5?=
 =?utf-8?B?dytDb1hqbFN3VmtQZmhWdmZpSXlhVXNSK3VYbU1DNG12Kzcxb2xvNnZoZnNS?=
 =?utf-8?B?azgyN1lOQmxOTE5ncjRJYVpPZWhqTmZIVlh4M2RDWGVqM1VsUTBac05JQkRZ?=
 =?utf-8?B?TDcyWE5HSjB4L1BNSEVSSXV5OWdRWDBFd0x4bjFiL0xwRUtYay9KNUh0UUdl?=
 =?utf-8?B?ekFtQkNZMTduWk5vckZVVS9lNkVhRzBuYXhyOTU1bzVNTHhKN2dOaDlPYTgy?=
 =?utf-8?B?b0IwK0tXMXBJejI0UWxLRURscjBVR3lubmxwbG1FdGNFNHM1Y0xzRE41RmtF?=
 =?utf-8?B?UmtrTHlMTTlvWkVtVnZsckJwa3MxenRybzNkOVhHK2hPMkdaamhFaFFDendo?=
 =?utf-8?B?cGFOaXhWbXdJbFVSN0VvV3RybnlmZEQ5Q09idXdTTW9vWm14T2JFOXB1ZmlJ?=
 =?utf-8?B?a3FPTGJHSXpFUUNYSGx5NFBkRU9xdlJQcUFpaDNTeGRLYy80U2FZcDdSaXgx?=
 =?utf-8?B?b1g0M3BoSUVLYlhhTDI1WEVscmZqR1k3Rk4vQVhxN1pXeWtoQm5uUjJhY2Fp?=
 =?utf-8?B?VWxqWVRSdHVvSFE3UE5VYmhlK25FRU9JSnJ2aXFzeXQ5L0xpdXI5K2R5aUFq?=
 =?utf-8?B?RFF6bzZYOVM1SkRIbTdsWjZXN0N5L0V2bStoZllMMG1XZE9EMEZIQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: e5f85aa5-a478-4683-889f-08df507622e9
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:14:03.3048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HjXbiAkeS7IwC03Rn5TPdS+/v2yyGNxmgyCz3dmWJubDm7LMEVUsuHw/qHMzUFuDyneVc9x+SgCjIGZ6UbGx4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB3058

On Wed Dec 2, 2026 at 9:44 AM GMT, Alexandre Courbot wrote:
> On Wed Dec 2, 2026 at 4:33 PM JST, Boming Kong wrote:
>>> Boming, do you think you could produce a v2 that does this,
>>> and turn the overlap check on by default after updating the couple of
>>> bitfields that need an exception?
>>
>> Hi Alexandre,
>>
>> Sure, I can do that.
>>
>> The syntax off top of my head would looks like this:
>>
>> #[overlapping]
>> 53:8    table_frame_sys =3D> Pfn;
>> #[overlapping]
>> 32:8    table_frame_vid =3D> Pfn;
>>
>> where table_frame_sys and table_frame_vid would escape checks.
>
> That's the idea yes, although maybe only the second field needs to be
> tagged in that case.

I'd prefer the order to stay unimportant. So perhaps we can define this as
"#[overlapping]" fields are not checked instead of "second field that overl=
aps
need to be marked as `#[overlapping]`".

So in this case, you'd want to annotate the larger-sized one, i.e.

    #[overlapping]
    53:8 table_frame_sys =3D> Pfn;
    32:8 table_frame_vid =3D> Pfn;

So if a field overlaps with two other fields, you only need to mark the sin=
gle
field (in the devfn case of PCI_DEVID, if we were to introduce devfn, only =
the
devfn one is marked, regardless placement).

Best,
Gary

