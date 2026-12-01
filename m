Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132696;
	b=NWro2Lp7XwnlvSVCbypnnLT8q+gjm10GqG5xgB8esx2eG4MyFhskWpwhwSkrTwuVpwP7
	 oo7YfOR7Qx42ZMjEr0z74FfZXQOLUg0bzvwdHs1zwHo3NPX5ZPefyRLZOoC956KnxR9IX
	 u0IQM3Vr4rTnRFAy9y4zzRKwyCrF2QPgEkIXQsuyfQl9lzPo/cInrZDSgri3WhZG2/YOy
	 tcWCA6NKxBzPP2nKbLYZfdrR9wW2svi2tMkze7aBvz0PWS8X+UcB4f3wAaD1z/SrfiQe2
	 T2ufivxwocXhX6C+PyVDE1Y1FNxDGWHD484eUrLULZW+32B9vDoYDLzV8xgrOXnpPkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132696;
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
	bh=7RpxmqPscT0pHNPXVhErr0WIdThUMv094f87hBY8J2M=;
	b=nyqiqVJc0bu/rd6ErPD3suPYUgtDSidVisyrUUhJdXb+Btw9qRTJr7Jlca48LWAo0FHs
	 evPKNNHStrTl1cgI+XXwL8iELyf3Xp0t4OZJKBVXudPPCWKbtVj1mr9EA4VxYKPPaNBso
	 VjbRzSc0beaMTWmI4oKQ719QL3ep1wrXNjgyLQXUWdQE9/+4zMRvdrPCjZQA8xZu/sj9W
	 eEYWBy9LaJ6sN72nmGnFWmBnvsNnlHlOAhYb7jFQOg5rDX71PbgZQIt1lQNWCZYHd2CTI
	 1EN9bjD54tRdeb9UuPi/55zb0Q08LhXOB5CPvfjkzsemDLy5Qn+HjrdahSHADVSPZvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=lItPgLew;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.141
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020141.outbound.protection.outlook.com [52.101.196.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B958606A31A;
	Tue,  1 Dec 2026 13:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B958606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=lItPgLew
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ga3Qn/OQIP4hzsLl1WNX95be3x5hNE25xQTw2nypqV92PfHvl6UPfSrgX/Bn4ykRi/X+K0kHhSR3gbo1M2tUDutU+jI/5Js5mzKjg160m6+SG7NsVWyVzo8q1vOT78wDabpfZsy9loyDboTeaO9z7llJ25yaG/LZhy6Di837MyHgdGDTmr87ym/oa8EZtfIz0Y2kVf/w/2gFTC/I2e+dHBFU1FSmraUX4FNnV44ftDcMafpFG84ZwkpygdYrPbUjW/G12O3i7L42U5x21nbaG08SBZNi0LsdJvVBYa5OSiekOGWl2qUVs1jOhRgFx2sZQfulC7BlrTA5kIKNwRQWrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RpxmqPscT0pHNPXVhErr0WIdThUMv094f87hBY8J2M=;
 b=Uu4q5r90Jy9sKbJJy0CyFnH7MFbOV8KPyirIWb1DhPlMwdZDLAye2XPJGUMu8UrkDJuNVtGEM1PvfC5rf/kzLcM5iyEgmCnoDfPzzAGzlTKLooBl+GDFByrprz0LZQYTWqFdZHyuKSRMnN+H+A6X+0qgRk8W7ykQuzId8+LVZkpPqeXkfQJr5jy9ZblOr4B37X4nmXzhP2rUwE82honnmvbkXtWyvM9JTq7ahilPYGAwJQsXTrbBkyZIKfKt2zvba9oFJr0kRNkTT4lQuPCn3wo18ecPbQjhBiGsOKZgU8eBOcwCF0v/zFzH6A980WoDxrNpRwpuDVzVRRPTP5ZESA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RpxmqPscT0pHNPXVhErr0WIdThUMv094f87hBY8J2M=;
 b=lItPgLewXfyZVQyTqAnA1Ve4OgxAMqx4b9zdlTYLIVScLqW9fEULvYOr3GfZhNDa6SYcTezcgqW3db2+dgYt4HMX/Q7sER5hENH7oKDrIkS7ZlKPfad0pRJEgy0k07/Tm/eRmQuCGdZPEi2Eg0b0+IfZ0SQEV49o7ypHSOin3MA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB5425.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1c6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:44:53 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:44:53 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 13:44:52 +0000
Message-Id: <DN9FWFVWFNIE.1MXCL7LV3QLAK@garyguo.net>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <lossin@kernel.org>,
 <rdunlap@infradead.org>, <skhan@linuxfoundation.org>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <work@onurozkan.dev>, <linux-doc@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <corbet@lwn.net>,
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261130234307.750295-1-tomo@flapping.org>
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0036.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:151::23) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB5425:EE_
X-MS-Office365-Filtering-Correlation-Id: eb9bb375-e860-4ee3-c582-08df4fb1472e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	WgfRo1i8b3VsLGKyKHSgU+zCVdwMb3OK68vigB4elV6kWj8MC66559eqlxuM85lpPEWSgrqXg+HXpKUKzuTZ/CdgkJ0LcTmh49BqVJvJVR8srM37Q+Vq0A8jQVvDTAfJljM+klawbI4oAPhLppozFWySR+3+nGi6ne32P256KHpOyGa0vO2Tc079VkI7F1Ako279xqJZK676xwPy5wJIHm9+Wst/7EWqwWp3sZKOq9hLBfpyFLT/g+7oE+O/FGzPqkyC+vIngPt/sTJ2rACvbfRZqgl9nKevFHKx2XRywfu3rQlaE1/m8Y5g2lKgnCVveOCmR5d1Rkn4MXq6CpRZzxd5/EZ4cXSjnHBjDMQBgKFUVHINU0lER6KIrTMyxuwSCM41KA1OTcibgpiMIHSXF3+iStEIh05z1K8MTJdWp7VCc57wl/g6wxrewVmsQ/WujhdRKhkmAL1itJ4ynTWf3RIWlYnNn887Yse+Qc6UTO/MLesj+z1n2iYz6109iglQmX+e6RqyG9gw4nIjg6jFSziDKTCf68zYb9gfiZEfd1cww7yjvaHZoah8071+I5u1ZE0Nn6XtlUlTMAT9pFywBCUotl3+7t6rdO0P6PXH9URacUKavrNZL1D7NyEImUMD
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c3k4eVdyU3g5bzNna1R3UFpNazNyNUxtSkl6K1YzZ0U5Z1N4YWp0T2Mzbi93?=
 =?utf-8?B?UFdXSTRlV3RRcXAwcGUyWFU2M3hYRHREUDlGSGVJNUhzSWJzejlwUlhSUG9k?=
 =?utf-8?B?N0FhVy9FZGlyamc2T1ZDVEdiNlVTYm51UUxWbnFjWDIxM2wrbFJWYUVKemQ4?=
 =?utf-8?B?aUg2Ulplc0tMTkJ3eE9EZWZ1UFI4djBSNnBMRnlSOVM2bnE1TXQ0b2FuenZr?=
 =?utf-8?B?NklZWVhiTnJsRUZCM0g3UFJ0TC9aMkxJRTNjclRVZ1F6ZnM5OTUrb2NIVnpx?=
 =?utf-8?B?UlB3M29iejBHWkdGbnhacVVjM3EwYlBzcUhyMXhkdHRHOTRUZjBlMmdUVStE?=
 =?utf-8?B?bVg4WmVzRjRGZHc4N0JRdDNrRElGZ3JQSi9TSW5sVXRJdUFpb2dLb004dUhu?=
 =?utf-8?B?UVY5NW9JRzhDeU02ZUY3eFowVnpuWmdkUTZZcTdlUUUvVW5QcWkvN3d6R1dQ?=
 =?utf-8?B?KzFFTFhkL0wxQ1dJK1VyRVlvVzVWa2NoUHpVVm0vZk1GWTJuaTlKazNXN3Fa?=
 =?utf-8?B?N1Jiek1kRjNDbEhpTXJzMjFBdjVsUm9vMnpPNFJZWG5sVk5RK0xZMnJJcEFH?=
 =?utf-8?B?R29rakkrcnJWMmYrUERjQzBLVFdlbUdReVZUT1RUbEdsK0FmdEZQTWpnb0hz?=
 =?utf-8?B?RVQ3TDk2Vm92Znl0ZXdUQlN1RlFqYkFWelQ1QjJyOFhndEE3N2p2c0ZwTW5W?=
 =?utf-8?B?SnhPS2ZxYlhpam9XVTY0UnBZOENhUEpNQ212cUlMU0lKaHFreE5ralJxYjVC?=
 =?utf-8?B?d2lWa2pzM3R0aE81KzBabndiMExEdTYvWm51bm5NWDlPak1RVlpqbnM2eERs?=
 =?utf-8?B?bDZMd2Z5MllYd0FxSTBFQ3lMV3pqYkZCbUVBYlFFdUdoODVHVHhNZHVsQlBs?=
 =?utf-8?B?elVnVkc0dm4vSVN0NDNXRXAwemR6M1lENkNibVlDVXVJQkI4YnVHTFpWZDk5?=
 =?utf-8?B?UmtyMmd0RnU4aC9oTWRPRUhGa2xwN0V4Qkx3Q1Z4REpjbUxWbjNNZmw5dTJ5?=
 =?utf-8?B?YVoxTmlYRkxRM0w3Rm03VVpOa3RTWW9SNkpXUlNtdWJ0Q0YrY01aOHlPeHlQ?=
 =?utf-8?B?aVNSdTFEbDdoNkpVdnpHV1hIU2dvdDFIMG5FcVZaa1g2b3NnVjhGTDJ4S1cw?=
 =?utf-8?B?YUxyTFdYR21DeWs0OVN1WlBMc0NvZlNKUEplV2lOclpZRjVtRjI3WVJ6SUdL?=
 =?utf-8?B?U2dqR0J5aHlMSCtkNjhMbUh3Vzl2WWNWMVB0VVlqZEd2L001bU9iMTFWMUFD?=
 =?utf-8?B?YTRmamtwWStsZEwzRHBQZ3BMbVN5MmhVdmpleEx3dmxHT2o4UUNKRWE5d3hC?=
 =?utf-8?B?U3M1aE5xNzdEZUJHQjRQZ2dnaGpGOC8yQUM0Rk5CSGFRanVqYWNVeldXK1dM?=
 =?utf-8?B?N25YWkJwWENQRTVwb0VPekRsaUptc2JDWm5TUm9VanBXWUlyOGtuMHdBenZr?=
 =?utf-8?B?RncxZ0dyekl3MGZNRUFjbnZiOFZ5dENYOTEyazR2amtFeEY0dzFIZUI3ZFQy?=
 =?utf-8?B?ZHVYZklKdTVFZm9URWNXeUZDdlo3Y0psK1I2SUV3ajRsSlBISk4ybjJEbGQr?=
 =?utf-8?B?NGRuMUNHNTNIditXZE96RTAyaXJSRDJsMzUvdW03SFZzYWlRcW1hMWpsYnhF?=
 =?utf-8?B?aW1BMkRGVlgxbDI2TmQrUS9XVk4rRURsTkVXR0V5YkhUa0c0TGpCS0dERlo2?=
 =?utf-8?B?dnN0WmMyakNjN2VJUHFwL0dxYXp6K2JFRFlwYklzTzJCUEVMOHlwam9SRmtp?=
 =?utf-8?B?aHpIcWsvTGIzMFgyVEV4RUQxRjMzOGdlZ1VPZ3VFNXAyUnJLRy9RZmduRnph?=
 =?utf-8?B?b2h5VVRibjVlUUNlb0Y0VGw4SEpYczFMZTBJY3pmYlIxMFpxTXE1NndYTDN4?=
 =?utf-8?B?VWFNSk5JV2dIS1lEN3BSZW9VNUVTL1dpK3lQejcxMU5jVUFFeG5yR2RzbG94?=
 =?utf-8?B?elZZQlJET1VWbFJsTmRXc0xUd3VPNUkyOStKOW1ZeEJhZGVSYU9uc2dBOUJV?=
 =?utf-8?B?ZWcrN3FBaFFDRXVRUCsxOFlaM29RQm9lWUduVmhnbGJFUUVwQ1JCT1YrajhZ?=
 =?utf-8?B?V2wvc1BqVDlLTXRERnU4Q1plT1o5UHZRZUpyMHVBZmY3eUJScFlUeFg2YWhu?=
 =?utf-8?B?bFpReXA1a2w5eE8zZDkyekwxZnpqMGFxMG11WkExSWhOalNxdVpEUnREY3Rn?=
 =?utf-8?B?d1hvc3V5YnpqRDU5blFpV0FLazZZeWZ4M3hhdndVNUszejBQa201TU9IVU5P?=
 =?utf-8?B?Q1JpL0NPQkM4V3JyWnd1cnljeDBQYmVoUHB0VnN3VW1RZFZhQVNvQ3NEbVFH?=
 =?utf-8?B?aTRnaWtSelRVVXBZWk5NZURwTGFKN3V5TDEwOEo2VWtXdWpzbEM2QT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: eb9bb375-e860-4ee3-c582-08df4fb1472e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:44:53.3190
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P8bW+oscqhswIx2sICfG46IYYjBZwlLpefsAhZAR0zsOklpNMnhFwuLx/9vxqd37BDqUn5+w3Okqj0ilQJr9qA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB5425

On Mon Nov 30, 2026 at 11:43 PM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>=20
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>=20
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>=20
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-hos=
t-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
> v2:
> - Remove the anchor from the Display link (Miguel)
> - Say that the Debug output may change (Miguel)
> - Suggest a method for a stable output, e.g. Delta::as_nanos (Miguel)
> v1: https://lore.kernel.org/rust-for-linux/20261115214025.2122718-1-tomo@=
flapping.org/
> ---
>  Documentation/rust/coding-guidelines.rst | 26 ++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)

