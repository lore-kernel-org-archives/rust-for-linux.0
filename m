Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797945439;
	b=QBunAl1H6cwG8LZpHYkTdGtC4gFg+wIq+kc1UWNTrKohYnw7kFEzimVpVljKg6yNEHNb
	 ZTNYBawp8kCyvfBCdM6F6fxkoX07GAv+6nFSSxAEAq7zU7T0wScEFOV3hbzg4V2uBY9QY
	 XHeMlwQ39RGzSZvpheKXWo1f+bWvMNxsrY3uBYrEzA5H2UWC21K38pHpvqZnoI1rVvPFq
	 UDro6aRZEqcDo08ZMxasV/aHyt+LwUCvpF4HfAtq5Nx9gaTi3Q6Bh8CKv6A1GWkhKCZxT
	 R8D2yfhDFWMBgJJj8VGMBqrWddvxPHm2xerqSXaBM1GYPL6ZKfnlNuY/x4cfFKMjciw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945439;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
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
	bh=UZ3Wr84L2D+Kk8HyCR8OrYd20iLWou+z5Mi34jRLN2E=;
	b=EX3TvALrBR/7Iopq6fcz3xeWbdoIr1pr+sKSEatvLpeFnvcNj78uelFbaSnXXOcDEsZj
	 KNDLQQASMsY7KRnX08r6coB3WuNJXJCDYMuQpIFOy+VHM3g5x+C25RSFfPtmX9XB/Ir6f
	 WqbOKEEferNt+5/cNTRircLf2CuQWRw88eK10ip+MwIUEwNDbEFd+AdlwjU5/btF7ihCZ
	 fxbzHhk3zwkblGoIkL14e17ewmOlt/TeoXLSJijk3+1m01Rg6y7+LRQO+vKiQWq2sU+qC
	 X7sSJL6GdgHh/1oOTSVsgoId1M+gXBVNLpHvU10SRVUNYCJPLu5d7CpfJ4pyksd1Hsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Pog43Osj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.127
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021127.outbound.protection.outlook.com [52.101.95.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23325606A333;
	Tue, 22 Dec 2026 13:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23325606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Pog43Osj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JRxrF2AgN5fGCYoy0aIRnT4dHz8BURVTA4IwtyolhG8kOM5SfSQLPiOUtJLcOdltnv3G2VSGtQQuaAIxkIQ5/6AtUJNlp5L76+Qv5MpGNxLUi7jkjWEr1cQ4pLMD53zIkv6be5VQSFFkEG1xJTcMAK96SS0pZQ+0FMNwotEvgUEKe5udRAYxcglcHZ/AvWJa250e9feXSPTPjB+ILF1qPgyN2odkbuW/oBqGhTGmrw5MO8p/u5z9It3ZnZpk14WZQd3qZFnGR2CLklbFvW1aAXOEKBLIsWCRC2tmHkLrsvYTSI38Mx+1bCPQOZ+iPmKKEPmXyaJuMgowijOwk9Tpww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UZ3Wr84L2D+Kk8HyCR8OrYd20iLWou+z5Mi34jRLN2E=;
 b=W4fmCd+GWHx3CXionBX2fPLParuYX/aeVwc/DHLvj/X0WutyLNAKoJWttdKGX8kuDliRoA3OFBWzr3e7jeL50HSJOm8mX26g+FMsyJGdyMWDinJ+dSLEh+bASh3DIkL1z/VpA3UKbvb5eqCmeL2wS3y38x8NIBBtgNT3isQaKichQMHtirfoE19lgIZMCdXkmMdNEYAelPMDHW0c12KAs/YewvE+gNOEPHeUkKfCLaCNlSU4PLUQpyk+c1IzF+p3CaZK7jRxl4m+HGeu4vJobtRuLbJq6f2bueHLVDMKgzem7khfYAoRDTViYNH4gQi0JnXRb59g6NTyfBm2jJV/cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UZ3Wr84L2D+Kk8HyCR8OrYd20iLWou+z5Mi34jRLN2E=;
 b=Pog43Osj1yAteKVsMvEbQeR93f8C7WhiEghKOx+FgoTcaKWdQf1Z+wiBawvqkVXiOdKlybQfZDEteCO6gqr4aj0VivCkGYjOB2vyIZ3dWoSpzx3p+rRhYw/hFHXNBePoPGSHdYROeXOQXdGyi2giKuKH74q5Ihb5xONtnLbpJEU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB7562.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3af::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 13:17:15 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 13:17:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 13:17:14 +0000
Message-Id: <DNRAGQ51MB8G.4A3PG926LPXA@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Miguel Ojeda"
 <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <abdiel.janulgue@gmail.com>,
 <airlied@gmail.com>, <aliceryhl@google.com>, <apopple@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <driver-core@lists.linux.dev>,
 <ecourtney@nvidia.com>, <gary@garyguo.net>, <jhubbard@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
 <nova-gpu@lists.linux.dev>, <robin.murphy@arm.com>,
 <rust-for-linux@vger.kernel.org>, <simona@ffwll.ch>, <tamird@kernel.org>,
 <tmgross@umich.edu>, <ttabi@nvidia.com>, <work@onurozkan.dev>,
 <zhiw@nvidia.com>, "Joshua Liebow-Feeser" <joshlf@google.com>, "Jack Wrenn"
 <jswrenn@google.com>
Subject: Re: [PATCH 3/8] gpu: nova-core: enable
 zerocopy_derive_union_into_bytes
X-Mailer: aerc 0.22.0
References: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
 <20261221145024.26126-1-ojeda@kernel.org>
 <DNQYBGNXYNY4.5K4A4QSHVWN9@nvidia.com>
In-Reply-To: <DNQYBGNXYNY4.5K4A4QSHVWN9@nvidia.com>
X-ClientProxiedBy: LO4P123CA0312.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:197::11) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO8P265MB7562:EE_
X-MS-Office365-Filtering-Correlation-Id: ca6f4168-c272-4106-f48c-08df602de5c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|10070799003|7416014|1800799024|3023799007|10067099003|6133799003|261026140227099003|261028144727099003|261021135927099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|56012099006|4143699003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	2pBIQJLHH49fjRd7GehaeE6a74gQyqWz2OSw1UroB8ABhBdN5XINrwab7o19mkcc49RqXZIMssxwoA+Frsu5OXs+puHKLNQO0EBZ5q05u6AJ/qIPSwZ0aqH5fyrYhdLR8BPW/FRFd6AqVnO7ZL/Q3ZDxKHG7/AZOp6oOC2ecZWYQnyyh76KIL4Pn0ByJUP9ZzfqDf+1C8FY9tbsSjr/ID0NRGn7hCsweTJAKOsi7MnFVMOLTP/DkQnDbFAWyPTxCzMFmYV8/8t4A4n7irhHUFTnPjnpJJAoCiYhsgB7sxIdcc+2vnpfBOCLjhGuAPOwwX4MdEYxe4GK7eK1ggR1gEs/0eqz/QZ+Fw3AeHVP/yaz/9I+jSJPoeUUM3vK3Q8RE94AMOM2fKBkstXzdne3+IQ+p0nNwL7Og+NnQqODOjX5u1+v2UGLxy2a+KhdP22anS/Avf7xilxi8Ff5Kn0l9Jq6pdImjl4xmglfI4w6tnRNP2guHOHmvc1WA7NAtNU4udV+Lv6U6qpN+RPXutIpj+AeCPHiAPQY39WD3FBYoD0CSMILu0kFD7P/t9U0vTvfQqnLorncmxkqWN8sb79jM94H67xp+wUoUGnNIYeq2NNo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(10070799003)(7416014)(1800799024)(3023799007)(10067099003)(6133799003)(261026140227099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QW5ma3hweDZpWEl1RVdYR0RyNk5QdmJxaCt2RjVaTVlPUnlQbXRWN1M4TC96?=
 =?utf-8?B?dTZvempaR2tmSkhQWHVuc2hCVUUxR3ZjL1BJdi9OSnhpaUdhR1FOaGRBS005?=
 =?utf-8?B?YXAwaDBlTXc1ck1KbGdic2xWTHNUOVREWE5hQ05tWFdpUWgvbUxoTXlDTlBG?=
 =?utf-8?B?YlBZZEM2Qm1OY0I0ZHRvdHM2WkJTd0xUbDk4bnFDMlgyMFhpRkZKS2RRWWVG?=
 =?utf-8?B?YVdTT3AxQXBqa3ppcll3eU8vdmE1U2tXL0pnYXdFQWJKOGNqNmN4VTdaR3JZ?=
 =?utf-8?B?eWdMOWVIOE85b1ZrZ050aURXejBmbktHR0tuWkcyYmMyR3l2Z3htMUtvVlhy?=
 =?utf-8?B?OTc1MTA2ejBSUzJua3hXdCtOd2Q5SGRSZmNxVm1ZV2tBN1hBamx2V1JkQjl3?=
 =?utf-8?B?SU1LTncvS09wRXJXWE5JbVowc0QrVElaclF3aHlEVFMxVGFYbktVQU8rZkpY?=
 =?utf-8?B?Q3lwOHVCR3V5Q1l1T1IxQTIrQVlaem9uNUh4SmtlNG9laExpQUlpMDVOTjF3?=
 =?utf-8?B?c1d5K3E0c3hUK2trU0l1dk1rbFJIZVNzOStwUVF0Wmd2VitiY0J2eGdvM2dm?=
 =?utf-8?B?aS9qaHB2KzhGRW5LeFBnQmRXeDRBaDhJeDlKa3F6UFlYNVpYU0NpRlE5eDQ1?=
 =?utf-8?B?Wm1wT2wwcEpmcUJndWpWTWRJcGNyWENYS3FsSjh6cDBoeWhHVnZOaEtXQk54?=
 =?utf-8?B?NjdZbjVGTWdWb2Z1SC9iNDRlT2FxdnVYZUNwdWxTREdmbnJlck1FRUVHcmti?=
 =?utf-8?B?TlhzL3dOd1hpdnE4YVBjVFFHM1RnaENEWERNUlZpSC9HcU9YQVd6Y2N0UFdW?=
 =?utf-8?B?NDR6c0dueFFGZ0xvVFAxY29kSU5Vek9ObTRqUkppOFhUK3FLaDVtaFVDSU1P?=
 =?utf-8?B?TUsvbkNoSCtyS29rdm0yVUFFVC9nK3F3VnZBVlc2b1VXY2pBdHBackdrWXdw?=
 =?utf-8?B?SnNKb0NLOHhsYS9wL29MZk03Z3F3T2lIUXc4bHRYSkUzMzlweWV5UUVXNXg2?=
 =?utf-8?B?ckJjRDUxNmEwUlpJa3piSzlDUlJRSU1JU3dGZk00UmxWMXpZVnRNSFpuRzZm?=
 =?utf-8?B?ckR5S0UyRHN1NEduVmlkTWZoSG1vNnY1RGlhbzJGczdGWlp4Q0Z0N0d1UWxW?=
 =?utf-8?B?WWJ3VUtkZ05PUmF2bFlORDNLeWpBQit3N1JUN1RJcjdiZGhZY0V1aDcxMGV3?=
 =?utf-8?B?RWc3NlNSNThJd2hoMkdPd1I4ZkU5UTlFalpRQmtsZkZFVGt5cHR3OTFxQ2ZJ?=
 =?utf-8?B?YXM0OFl1cEd1elVzVmVSeU9WbVQwelB4aUlPM2xoaXIyeXFGZjN2N0Q0L3Vs?=
 =?utf-8?B?d25aUDl0NzEzY0l0TE9JcmI2K0RTQTcxVWR1eGJZWGQvMk9GdG85THA4VXR2?=
 =?utf-8?B?RFk3anI2QmRqaGNMN29tbzlHSnduaGlxakkxVXNTMUgwS0dmSzJjbUJTVVhU?=
 =?utf-8?B?ZTZEbVAvdGVPQWNQelRXRjgvdWNLSmJRa3BlaW4rV1VjZjNpQ0dtNm9SNTlW?=
 =?utf-8?B?Y3dTVUxSYW9FeGhpQWRUclowc0hyU3AwZjArVitkT29jcE4yVkNudmVnRm9x?=
 =?utf-8?B?eE5GK1BwbnBWNUU4ektnYnBPYnEreTJmNlBjeVlDQmNhSFN2YVRHNUk0aUw4?=
 =?utf-8?B?WmJJK2dhbVRYUEcrR05DVlVoTjZuRXF2Y2hhNFEwVWlidmd6M2dTVS8vYmQ2?=
 =?utf-8?B?RkhRMVNuZ2xraDdhVEd0ZExZYUFWeGt1djBzdHR5b1l5STQ0NmlPYkVLblJX?=
 =?utf-8?B?U0pSWlBWNGxKOEgyVlVDRXZYc3d6ZVZzcXlUY291OXVlc1VkTnY4RlcwM1dw?=
 =?utf-8?B?OVBjaEhJVUZkSjBieE1CU0RSRkhkSjNaeW1ic21IeDZIRS9KbjdCY2VSaWY5?=
 =?utf-8?B?NkkyZkkwRnY0ZnNoU3RzdDBxZkRVbktZb0dWNFgwWCtyYzlzOCtQdkJ2MFpP?=
 =?utf-8?B?c1FoSHl2cStESGRJaUNyT1pmSjhsTWhUWmxpNTFsRENueFFJVFdWQnBPWUxU?=
 =?utf-8?B?WVNsS0Y3Q1hITmpHZGpCV2RYYjN2SE5OcWNJM0swWEZsWGxNcEtOMnhYeW01?=
 =?utf-8?B?ejlVYlF6cmJsSGRVR1p4RjNRR2ZvVjJwYkFCSTBtTXhHY2V0Z3AxeEkwQ1Jq?=
 =?utf-8?B?QkczSElEbEwxTUxpeG5pSXVDdjZHMFFydmNKMFlFQnlUQzJ5YzBKa2xEOTdM?=
 =?utf-8?B?TFRMRFo2enpWTTMvZklMNWpmNExaUjhXYlh5OVlyTU40elFTbHBqWXJGTlMw?=
 =?utf-8?B?NEoza0Z4S2FLanpndnBON3R4cmhGYmdtdUZ0V1g1MGdJYXdQZDRweXJHNkhJ?=
 =?utf-8?B?c0RiUjBjRTZSQU42MUFOL1Y4NnhoeG9oazdBQmxDdVFTaThNSERSZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: ca6f4168-c272-4106-f48c-08df602de5c5
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:17:15.5792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d0AwPMLG7Mz6TyaVawDIE1DJw1B+4wkdoMrqr26Lv5OO4hkbo9EqPu+sVMs/kx3SsoSeSNDU5R8rIswQGyFqCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB7562

On Tue Dec 22, 2026 at 3:46 AM GMT, Alexandre Courbot wrote:
> On Mon Dec 21, 2026 at 11:50 PM JST, Miguel Ojeda wrote:
>> On Mon, 21 Dec 2026 12:30:07 +0900 Alexandre Courbot <acourbot@nvidia.co=
m> wrote:
>>>
>>> Enabling `zerocopy_derive_union_into_bytes` is the only way to switch
>>> these types (and the code using them in Nova) to Zerocopy. The reason
>>> why it is not the default is that the rules for unions are not
>>> formalized yet, but it is believed to be sound on all current Rust
>>> toolchains, and is actually safer than manually implementing the traits
>>> since the derive macros at least statically ensure that the types have =
a
>>> safe layout (no padding and variants of equal size).
>>
>> Cc'ing the `zerocopy` maintainers:
>>
>> Cc: Joshua Liebow-Feeser <joshlf@google.com>
>> Cc: Jack Wrenn <jswrenn@google.com>
>>
>> We discussed this recently with them, e.g.
>>
>> Link: https://rust-for-linux.zulipchat.com/#narrow/channel/605308-zeroco=
py/topic/x/near/637500993
>>
>> as well as in a call.
>>
>> If we are going to start depending on this anywhere, then we should
>> probably mention it to upstream Rust too and consider enabling it
>> globally.
>
> I'd advocate for a global enable, the alternative is not using zerocopy
> and instead implementing the `transmute` traits manually, which as patch
> 5 of this series illustrates makes it very easy to not maintain the
> required layout constraints (e.g. no implicit padding) that keeps it
> safe.

I'm hesistant against global enablement. It's quite possible that the API
surface will change (perhaps by requiring a `#[zerocopy(unsafe(IntoBytes))]=
` or
something in the future as a way to promise that the safety invariant of th=
e
type to the library, so we should at least have an easy way of auditing whi=
ch
code depends on this feature.

Best,
Gary

>
> In the meantime, if we could first enable it locally for Nova it would
> also prevent new code (notably vGPU support which is getting ripe) from
> adding more uses of transmute and thus technical debt.

