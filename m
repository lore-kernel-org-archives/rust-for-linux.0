Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798165356;
	b=BpcWHOrD2YENa7kMnrAfaJheqIKDmTiP78efIMfw5kmWeUnRdYjcR7QBYWI8KNXCvAUx
	 rV4U1//5aK1X2AgZgdHgPyyPsTAf/sElVBvHX8X5xg44M/ApenKgqQH11TF0gaaHAEuTi
	 P7rHsVTWlabVX25ROeVwkf+AmGTz7/nnPYbcHD4RFpFO0F3IvwLCIFXTIdBUTtLzSOtQm
	 KjmxvejEn1p4lG4ZEtxwnJ93pV7L0XVDUwlH782DCb6yO8Tp76+aAsFHlaSQduBL5Fuhv
	 NU8ffdWT37xGXyIoAp2uRgASK41LnN/X8tIYDOarXAp8sVnFiQP4Te7Q1ByYhqaOHEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165356;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=JicfZ8Eq99bwwds5jb0IFnpt/Wvb5YQjNYbG+aJlx0Y=;
	b=YJqT/fgAQFyE6WOmcFS+S0Qxsrd4vmadeexTskhrWBF5Et1GVGeIv5LPBI6OMGsEu33Y
	 RQ0aUKE6zFQ/Pbk02mLpLTUk2dlrcHkgEeNN4dKnaTDVDhEcYxO7YQgfP+yLKnLW4nFQq
	 raedyAAzpad91NKBOHWhCanvTcNL3owvJw34PHx5Cs2vK+KfyYg+wNMjrXB0uotb/2P1Y
	 Na/03QO+pB4i+tCm4ikKEN40gU5qgDKP4nqXzk25cjozxO90OqTF3TP/Euu2mbd6tM6I7
	 UTDJmHlbNPfe+pOwaXkWZ3/h6RmINPdKCPflK7SZWqaNYt3poZ3A0R0nvphesso85/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D9fH+Q5g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.58
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012058.outbound.protection.outlook.com [40.107.209.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D004606A322;
	Fri, 25 Dec 2026 02:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D004606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D9fH+Q5g
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C6DTrEdXvuZ7GxtrtlWtfSbs1xvbhPhlfkifeUQAbkyLK+nDFuD6F+H9940zkeCoHWUYrGpP2dCXW1NpDY9wL7e24OngPx/UiotYz8mo1oX3H8NeiYNjKGJFYJ7BS+QZ+h2APRNg6uIXF1+OZdH61p4Lp6BmhXZFYc+RC6kKXcTWJcJD9F/FbU0vsxtQkNGKl5R6xFA5YwT/1w9aO1Q6QJgFBiomaPYHhhEQsqlezaYASJ2bHdjc3SySKIsZbvmxqTSt3v1PZ0XxE8jRDgBqfl/WDtGkif9upCm2DOSqJHkWsMjKvrPm3l6sXwaSrWPebtfhg0hSbIUCcOCtTzNUXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JicfZ8Eq99bwwds5jb0IFnpt/Wvb5YQjNYbG+aJlx0Y=;
 b=hjot8hQuXfgy2MhcPrQ55M1F0TLJEcNUdRVcwOiCFWjeaPk6NUR0dcYlyVHBy7nOLIHfS6relNEmqUgZZeswU/GojNBIWnYdHSF0BDtMXQ6lFTMmViZQAt5qSgu8Zr92uNkEfotG6IFwnosj22U4Fy6ohw5TXElkI+LpLvff+EVvhgwFIA6TAKcpCbylReJeUj6WS6t7h4H1owUiK3plnb+S/pKSvEamStDxYb0kTq5tlMD7TbLQZ8U+BIGXvPPjhgiKat/FKfo+zkHeT2kpZmaD7F5Bmr1siMC7CQ2zimU1iJHMtXAMSQzKx/RsaH67FfOuEJ4YqnMzp2lGj6f0MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JicfZ8Eq99bwwds5jb0IFnpt/Wvb5YQjNYbG+aJlx0Y=;
 b=D9fH+Q5gt7Q9VhzClKRZhbX1jSSDQ9OfG5UJFNwvYtnc1BfNQnw3jDx7j5AemLawHd8K8RSHIYUan1EHBYfnTF1se0aQL04YQDu/fDLC50AHlh2vz1Z9bkOYPVfes0Ass3GITUj4pVY9AGb29BAc65jYPhcf6IKx7lcUbDDh/rA3YHJnFyoxjmVZ1T2PMOGUhMmD9poFsSmCYbGkZ1ZribFn0sm4yJS8EDSu8QruT+QfgTpmoMUpCoRNMNK+WVJYVl136b3FTDV5eP76hThRQDwVI3IlUNPrqj0jMnjzaWutO0ClUZSOTl9UwlWkVWNcnGU6koI5Usezo861HXLFaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DM6PR12MB4330.namprd12.prod.outlook.com (2603:10b6:5:21d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 02:22:31 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 02:22:31 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 25 Dec 2026 11:22:23 +0900
Subject: [PATCH 2/2] gpu: nova-core: gsp: provide OOMRPT buffer to GSP-RM
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-nova-r620-v1-2-868a276c4c1d@nvidia.com>
References: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
In-Reply-To: <20261225-nova-r620-v1-0-868a276c4c1d@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0052.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::15) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DM6PR12MB4330:EE_
X-MS-Office365-Filtering-Correlation-Id: cb0946b5-4ae9-4eea-8984-08df622dedc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|10070799003|376014|261223233116899003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022115727099003|261022075727099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	NEFEganwFihzwRi2KCLqXMZwfxOQPQlB12+HO2QmLQ6x16bZkzIF+1oRUaxRhlsMh4YTp9+XbV9/LxYE1G/lpURHZiAh+UPOUXaxHArCuFgUOrvnRTNLtjI+hs/B23Tyz1TTchqznoShCh/+kAJpJnO2AmvqXY0tTwRdkK/tN5y7vmrXLbs0YVJ8j/oaPyeo3PG8nJYwuupDK8rGQnfc/UCLywB88Z3mFJILok+OExfbM4sUNNJjAOtfBrMBigxVdx2KSmdK2Q5MvWvHjSeR7UzPxiUYjLCjSAJ+VtJqJc41OtlYQA/saaMsrqgYPoKcvIHBWxXFm5EEAquP74wfBh8ZdZJ68yutt+xeFZ0Pb+MQz9RLGPbnDYRv/AVq/uVtFlRaJaFsWaJ3m/LLuu3tjLvi2pJbjzgLEAB7ido1z5X2WEQPMKYPyfsDPIp6/GbalxgccPt+9H4XbG86qUSQHSVlxP82hNoCXBZhJ18aoI/Cj9u5Rc0I/sDHOl/WOaJ6W+ouBSeASnEVil4TJ6y+QxCaJ3ZAEsqhS4YWLZXwDAJYU5jINMXp0GrbniQ1GHktXKNi4BfZq9iRiOJvhk/2TDozKDGGJXRm4ux/LdVpcElWKk/OXARMgbCmmxLVUw45cAZhJEkWoQouYruqxfgrT1+aPHxxj+/mQwZ0Icj/Aes=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(10070799003)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0MzaFdCakNzcmNQTXpqSUhCUXcrZzV4NEFNWnFqWlhtYmRMSGRZenFYalRm?=
 =?utf-8?B?UUJ4eTQvQ3kydWFnWXBZNjF0SHF0R0Q4YUlkTnJvMURsOHBQbmZVb2FuREcw?=
 =?utf-8?B?Q3pXc2h3aEdvcm53RGoxS29MVVpaL2x1WWtjbFEvWXBKRy8xajRDSDg2anZR?=
 =?utf-8?B?N25xQkVBTTVyNWNQdGlJS3djU0JubXFuckd1RW5Ib2ZGRXYycUhNYlJIM0lT?=
 =?utf-8?B?Zm0veWh1bU81S2pLcmZScWJnZVpNK2E0WTBIZStWbm5ldHNOb1Q5ampTZm9Z?=
 =?utf-8?B?a0xpbFpyYllpVER6Z0dVZ09BWnBLN1VVTDQwSFgrc2lIRlFvZWhSVWw3b3o3?=
 =?utf-8?B?NlhBaFdaUkh4S3p1V3AyVlBMWjhBMzdaMi8zVzM4bXpkdUFWdTEzVkhXaDNP?=
 =?utf-8?B?VG44T054bHEwYjBBcTJRcGlSL0RmZlowVUV3ZDhuSE9Ddm92UzAzdkVjdGNY?=
 =?utf-8?B?R1kwNjl4eCtQaEZRZWI5RVRZZlcvNDNVWXFnbm5UbmFSZXR1aW04NGZOOXZB?=
 =?utf-8?B?bkZPY0xLbVp4K2UxTFZzd2xtUnNsa1N4MFlPNWVMK0Vycm9GVG9ZOGt0Zyty?=
 =?utf-8?B?Z3ErNUtVa2k1c0orYlhIaFJXb3kzOGEvdlRBVkRXSUhnNVdJQmFJZ2U2cHEx?=
 =?utf-8?B?bUZKYko5c1praHJNczc1ZTZXVll6SnlYMkIycGhnWjFoV1lucXV1TEFuQm01?=
 =?utf-8?B?czJuYVp0SUhsZG5mdXFZOXFocHRQY3FzWjJTLzdnZFhiMThmZlZyNDRxUFNU?=
 =?utf-8?B?eStTRlhVdkpTUy9ESEVQYkkvZ2F4d2NWdk91Y0VQWUVJTDdIWk1MWEpkTXln?=
 =?utf-8?B?d2xzZ3pmbFE3bHJUWWhHY2pJdU96aEdMZXhOWU4vWVRQVmN0SmxrSFJ5TG5Q?=
 =?utf-8?B?V3Ywbk1VOXpyMm1RT21La01udnhRY0NDbzNscUhjRDJCR3VWT2V4akw1VFhT?=
 =?utf-8?B?eGszNnNhcUFLWW9STW5QT2gxaEZBczNpbDJWdk04dmRJNGw4a04yckdNeXVT?=
 =?utf-8?B?TE5LaDZIU01GdVlSV2pxcGdwYWc1NEV1cmlUNjIybDNUV3FxSEs4aDN3RERq?=
 =?utf-8?B?UExFK01ONWE3ZWVTbTcrV1FXWXZPVm5oRXYreDF4eGxnbHNBWEdLQklmaVRz?=
 =?utf-8?B?MEtQNUNFUXo0dVZSR1lBMUZpaWVoV3NHdUxuRVhzTFlEdkNCbk54ZzFRaGpy?=
 =?utf-8?B?WXlPemVWbXZqWGdPeVdsbGZHbWVpZEo0TTA1UFB1VFpVbUFsNllSTEI5aU9B?=
 =?utf-8?B?OWU2eEZZa1pESmpUQ3VpQ255ZGEzVnVXL3cwUmtjUEFwaGRHeHltMUpnSGlt?=
 =?utf-8?B?OUlOY2dJbUN2ODRFTVhOeVhNK3oycW8yc2dxVHFKSGhzY0h1OEtmMWJzUHZ5?=
 =?utf-8?B?SUpiSVdqYWkyRWJlMmRoSzg0d3hjNkxzNWF0SDM2YzNLdHpvVHNzMXJpZUhS?=
 =?utf-8?B?c2F2MHBMK3pmSVVUS1p2MXFrYTg5V0RMb2FlZkFNcXRWZWlHVHFrM0tzL2h3?=
 =?utf-8?B?WTU1c2l3UFQ1ckQvd01ManRZZzBYQjEzTnl5UGFoUTdkcGdac3NXMlFKNGpL?=
 =?utf-8?B?ckY2d3cvUU41TGh0VzNyU21ucFY3SmxRYlZMbFMyeUlGN1RpNkc5ZU9BY3FY?=
 =?utf-8?B?VjZwNkNaU1V5NXN2MzVCVGVCK1FRdTJwNHdjSWsrWlVDTEVXK0JtejBvdm1D?=
 =?utf-8?B?aUYyS0xEYnJRK0tQK3pJSElVNjNsRUhNUmwwL01JSm9GdVVxZXRVYzJQWG11?=
 =?utf-8?B?SEtWd0gyL0V4UForMzFSYU91TkZjV1RKblVJZHZvc25zemNSUTRVRDN5RGVt?=
 =?utf-8?B?WDNUR2MzRGVGUjdNaTRuOVNCbzRVNGUyYzhCTGR0Rk9PdFZyU29oaFFVQ2pM?=
 =?utf-8?B?SVNZSHMwK2psaUV5OE1qeTZLalh3UGNmZkxqSkhUWDNWdWZqekhqM3h5aUF6?=
 =?utf-8?B?SjM2czRuMG5LQjh5cGdYaVkvNE5sUUlzYWltcWxidGIxM2YwYitiaUJGN1Az?=
 =?utf-8?B?UWZrWXhaNXlrWUhoajFnV0kvM1ZRNDBpY3F2MnFlQjA4SEdxUmVEd1VyRDdY?=
 =?utf-8?B?QU9IU1JodUhKbXp5MTJMQ3o2ekVlRnp1VGZCNU16YmNuS2hoKzdJenh1cjlz?=
 =?utf-8?B?TlIvaFBYc0Nla1RmRjhTQWFtcmpPdCtIdkhXU1VhdE5ta1ZGLzdMVXpuV01y?=
 =?utf-8?B?UWhOMDJRNmFJTDVxVFRvdCtidjQzcU45TEJEdHZUWXB4aGpMbmhldjhUM2tv?=
 =?utf-8?B?VHFBbWtTMUtob2U0dTdPZVVseDdyYUZXdzdxem5yQlZIVjN1SFJoOS9GUWtn?=
 =?utf-8?B?WlVzbDN3aXYxTDhHWHVYeHhacWR4TndKOXl1WHJqNjluUDRpSWoxeWVLUTkv?=
 =?utf-8?Q?bUWvYOMLcwjMP2BmvTwCk3O5R6uZczlCDgGG7BNEK4aXE?=
X-MS-Exchange-AntiSpam-MessageData-1: 5WTlrWY3Yu45Sw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb0946b5-4ae9-4eea-8984-08df622dedc1
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 02:22:31.2825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T6+yBUc+zWH1Z6zUpQdxoRneNWNgs4d4EbceTAuaxhRcBfauPwDj8v88g70L5gRsEUF/Z0HDNXR9mxAa9pXnog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4330

Starting with r620, GSP-RM supports an `OOMRPT` buffer in the LibOS init
arguments to record OOM diagnostics. While LibOS3 treats it as optional,
LibOS2 (used on Turing and GA100) panics during boot if the buffer is
not present.

Allocate a zeroed 16 KiB coherent buffer in `Gsp` and pass it as
`OOMRPT` in the LibOS init arguments. Older firmware ignores unknown
init argument entries, so this stays compatible with pre-r620 firmware.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp.rs                     | 9 ++++++++-
 drivers/gpu/nova-core/gsp/fw.rs                  | 2 ++
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 1 +
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/nova-core/gsp.rs b/drivers/gpu/nova-core/gsp.rs
index 31d9f6d3b582..af04c19a3578 100644
--- a/drivers/gpu/nova-core/gsp.rs
+++ b/drivers/gpu/nova-core/gsp.rs
@@ -48,7 +48,10 @@
     gpu::Chipset,
     gsp::{
         cmdq::Cmdq,
-        fw::GspArgumentsPadded, //
+        fw::{
+            GspArgumentsPadded,
+            GSP_OOM_REPORT_BUFFER_SIZE, //
+        },
     },
     timer::TimerState,
     vgpu::VgpuManager, //
@@ -147,6 +150,8 @@ pub(crate) struct Gsp<'gsp> {
     rmargs: Coherent<'gsp, GspArgumentsPadded>,
     /// Buffer in which GSP-RM reports its own state.
     rm_state_monitor: Coherent<'gsp, [u8; GSP_PAGE_SIZE]>,
+    /// Buffer in which GSP-RM writes OOM diagnostics.
+    oom_report: Coherent<'gsp, [u8; cv!(GSP_OOM_REPORT_BUFFER_SIZE)]>,
 }
 
 impl<'gsp> Gsp<'gsp> {
@@ -166,6 +171,7 @@ pub(crate) fn new(
             Ok(try_pin_init!(Self {
                 cmdq <- Cmdq::new(dev, bar),
                 rm_state_monitor: Coherent::zeroed(dev, GFP_KERNEL)?,
+                oom_report: Coherent::zeroed(dev, GFP_KERNEL)?,
                 rmargs: Coherent::init(
                     dev,
                     GFP_KERNEL,
@@ -175,6 +181,7 @@ pub(crate) fn new(
                     let mut libos = LibosWriter::new(dev)?;
                     log_buffers.init_arguments(&mut libos)?;
                     libos.push(LibosMemoryRegionInitArgument::new("RMARGS", rmargs))?;
+                    libos.push(LibosMemoryRegionInitArgument::new("OOMRPT", oom_report))?;
                     libos.finish()
                 },
                 logs <- log_buffers.into_debugfs_scope(),
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c95e4a16e7a5..146e4a5bc364 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -919,3 +919,5 @@ pub(crate) fn new(wpr_meta_addr: u64, libos_addr: u64) -> impl Init<Self> {
         init
     }
 }
+
+pub(super) use bindings::GSP_OOM_REPORT_BUFFER_SIZE;
diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index b1f896bd837d..c98150ac4082 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -77,6 +77,7 @@ impl<T> ::core::cmp::Eq for __BindgenUnionField<T> {}
 pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_3: u32 = 3;
 pub const NV2080_CTRL_GPU_SET_POWER_STATE_GPU_LEVEL_7: u32 = 7;
 pub const NV_VGPU_MSG_SIGNATURE_VALID: u32 = 1129337430;
+pub const GSP_OOM_REPORT_BUFFER_SIZE: u32 = 16384;
 pub const GSP_FW_WPR_META_REVISION: u32 = 1;
 pub const GSP_FW_WPR_META_MAGIC: i64 = -2577556379034558285;
 pub type __u8 = ffi::c_uchar;

-- 
2.56.1

