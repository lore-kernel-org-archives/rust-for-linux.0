Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597493;
	b=j6ZgMj2nAPb/6mbU3tflcQzcew+NUbxOiBAs+Kmuwgbp5vw9fICpaM7QeGcG7qn7zZNa
	 dUAW0sxLxgN49q8m02rErzc8ef94c532Rbtduba/UWqHpvin83/dajsQW7EgQ574wMDr4
	 61weH2CwQPjwVgbJIjO+5sGsNoD59a6RO7T1qB/9vcmhobGhRwzR8/uNp/e2gi57yA377
	 u9i0MP0nOSsG72tkUIKZz1kvzY5eVREBjFQpQLBtiX5bXSE7VijVwWzkwlCbbYM5uW3TP
	 5kF9zGOFj9Hc26dfzqyRXVA3iq3gkIyDx0hA/ZHJIHLbHD3Zdw/PPTbNGLobMooELdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597493;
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
	bh=euJHoJX2cjTTFGqtoxrVqgOqQSevoxCBCVTDX8k2X+k=;
	b=ZBGOIFb+ULC6FZ32qWsO6qprlax/CfKwvL44k27W7kR4yAg0i0mLHMsHfR9DbrRoufKY
	 KX08d03DUSXZCsClLmLYQzE0RJ312hMm52Kk/dk4XtdgnOkZkeNjmDouWhoEciMzDGw0W
	 hs11sCSjULIYdc+SwbNcN6kIiaqqP918BsW+2aDV036mTvpsJ+vSaRNDHkqtTLoPXFN+Z
	 PC+zh7cs2HnWtlDzpur0UyYWQ5yFJ3cxGB+AGgSjU45DndCCZyO/NJELQ0C0YMSothSQ+
	 Qm4C+CqSgCiZgGYPG73K2pYz4dh9HPzRloapvwS0fSvaU6+Rshzng/wHKtf4bHu3eTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B+fmucyy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.47
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010047.outbound.protection.outlook.com [52.101.85.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC2E606A33B;
	Fri, 18 Dec 2026 12:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC2E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B+fmucyy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aMJ3XLBfVgwfp905WeUU5zkje5oWqRgBWyLmZu4m0hMnXxvGdwvfKxJ1ZHQgdFafIBBvxe4Q4GS05CEboUk7PcEBs1YJC2SZQNSIywY0UPJn7nsihf7Tw5rq7KqrDk1ZDdjtM5kDmEphPP9rchtJMini4GvhWYf1LUmPBqDw/PfcQ938hBOKi3adVkhS2RrunYtxs88cI6Ip9uroravRdEE1dn89UckkXscczqM27vH+uklJFrjfRtjva0A1RyylWKpMYTAKp+rZ8LaY/egfBu8CHTubcn8ePGTK1N8GGo9JAL/LQRxQlnp88rhaYjGSY+NBWh+MF28i9JlH0/19MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=euJHoJX2cjTTFGqtoxrVqgOqQSevoxCBCVTDX8k2X+k=;
 b=Jo+s0e4noq0CgDWcRLvpBDWICysuxZXR8ypkGMYtB6I8LDl58jMld6dQwEr9f9r0dW5YJFu5aMX/pvTphEVaN4RKMlRoWETqXPAh21gmFvqzsdU15eJ/YcGKYekfvMW1po0Q2iTkR4dcNrCdiygdleeCyvkwcR4K4rKNH4bJpxWntEi0MGIxz4GL3DM16CFkgJ9Kk/x5cjDPGdwn0ZtDV6i0BLibTyG9hJb+eSgYVEa3wnMCJxLfwhSPcwGjm6jSCQV1mwIgrJZ1Ny+zg2vIttIcagMC8Fr32fBOxJdASsAJDI+hKXlsadSajEgojLTJ8QgvFdhf9bcKkMbubOXCiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=euJHoJX2cjTTFGqtoxrVqgOqQSevoxCBCVTDX8k2X+k=;
 b=B+fmucyyrRXO8DbeI6RnF3kjQiTdz50j5kymcARFfL1CCN6UQGcZDbgLjUY05LWQLhMYMTd7+8hiwJH01z+nHluZFTwhW9avl5WBTeW+gfnAfqQPb9ae+iXGOwySDbF8SuJSH5sIPAwdPPFSoqSx9ZiBqxk8GL2qDDIIv1t4G/GU4uUSBwK35wiS8/SxV/32DU7Moo3cBHxD0+Wb1TLfYyL64XBw9tCEWrNHNpyp8XUkBnJ7FUW50UwVfLqvLdXNtRAQ11EMDVZ5ZQvrSAlzaPQxu5j5FxgP5AU6XUiSvMqCm0bzNv7zSwlTVatYKvPOuUrpf+X4NUyPq0Bd5fQJbA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:38:08 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:38:08 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:44 +0900
Subject: [PATCH v2 6/8] gpu: nova-core: gsp: use dev_dbg for unknown
 message functions
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-6-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0005.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:26f::9) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: a10c4056-495e-49a8-4296-08df5d03c523
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|5023799004|56012099006|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	q6/Pw+U0fi6wKHxZKWrLL3hug1ExyiP/ZhoWcZO/OOH/PqGYeGRNv58TarLzpPqLT4+fAFTktiSmK7eZhXCWo+xVUTXtRMjfnPhUEb0QZPoIvHxDmKMHC1UTTUxXysF8I40iKFUeS2sAF71eS8W5XcHShvaq18jNzJLWD0DxCt02uUcEubGBJ/8022RkWn8EeJ9AYdZr/nLLiETEu8OTpUJUu9gJACdv4fuHkjUYJPcuEJbIkXSQ6wX5bqIxiRfBqWT4+lX9eImapWckCJ2v69y9M92hhXgYIq7gHYq3WnWYsvmN/M02s9x6g6uVdGPbuz8IwOIfMiVXFeVUWiU6lLfB45GWUQWAVbwvSUrKxdre6qZFcksnLfXqXAh3JXH4tjhXkmUSUKQoRCKXEDTjB7krTn+dPzQPQlpe8rg/mzKYFGmc/BUwi/j6W+XH3k2NIohGeq7Mzpe55LS+jjtl0psKdDkZz9pTbzWVWV/Y93yjVpXgkX3axpdaSxsYe8eMKotxr+r+VZFi59mdMKqQ2Nt9Mb/JpYrlu3jngDHDgIx5TKABSv1WLpMcsM4rbbmvyL1zWABRSnve8pWl4y2H3dYSHcXb8VKb4CJpxGbR0pxMfJ3K5AQkMQ86H5WvwzX+Z8pFwOS6dvQibgt4Dus5sFrTzEK0LP/OLVc0pNvRL9c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2lRWWlDZlVzaW5HSEFQQWRCU1V4bHBETXVSbHExOGhQbGMxUTRMOGxRbUND?=
 =?utf-8?B?VEVOenpPbis3OGtGYUV5elF3Q1ZhOTFkQUFOQU15bHhreWsyZ0UyVjBaMjhz?=
 =?utf-8?B?L3pvajg0Y3BhWmd0S2pycjVvQWdydWhEdFdZQS94QzVoN2Y0TU5xYzVMczFB?=
 =?utf-8?B?Y1oxQWo4RkViNWRJUEEwRDdJUWJHeE5IZ0sxTkx1Zzd6VlBiMmlzdStWbkVm?=
 =?utf-8?B?czVaOEtTWlpueHlhdGNvd3ZUdno2V3l2TnVLNEZvWGNjSVRLQzlQQ1RsK0t5?=
 =?utf-8?B?ZEowdE1XVEpLdHk5KzNNMkppQlpZWWlPd3FkNGlwKzhWaTVBTm1EM2xyaDUr?=
 =?utf-8?B?bXprRXl6TjJNN3hqZTZ2QmRJOHlWNENUUG5RSWtCQlh2U3pjTStEY0VtVEtL?=
 =?utf-8?B?aGtxbUdrTWtqU2djUkNHMjRTRG5Mb1hMSXNJeUtyYXcrdSs1L0h1M1pIM0pB?=
 =?utf-8?B?RkxscEdzVC9BK2QzS0dYQkRjejFDZEU4clhhemVFWHdXR1NmNGptYnFPRTBr?=
 =?utf-8?B?ZTNJcEdLRkZEVWxuL0g5Vm0veUNVbzlRZmhZcjVKaWFwSXBFWlBBaEVnUzhl?=
 =?utf-8?B?ZUc4d2FKdnFYeFBoVUFvZEVBYzJUS2lKQ0xMN0IwYmlsTVFvN0FEbnZPK3NM?=
 =?utf-8?B?Q3R4QVJLY2J0MGxURkZFZHY0VlA1NUJYVThhK0s0WmNNMnRPUEw1c0hLTDhx?=
 =?utf-8?B?OGxPU3Nnd0xnTm1Oc0VmcWpxUXpTVVVwTTZ4OFVTN2ZFRlQ1UGNXcGI5TE5M?=
 =?utf-8?B?OUlsd0hDZ1VaUEtkTllhY3Blb0gvTURYWS9CdklJSUxzZkdtODdDSnFIM3E1?=
 =?utf-8?B?V3lsSjQ4WFZwUmZIcnoxdHN0cGNWTG5mMEdEdk9wMDNqZmo1SEp3TVFwc2ZV?=
 =?utf-8?B?cmx4aFpVWXlWeS9xQVE2YkJRM2NWWVBlMXdMakRwWDlEdTAxYzZrNk52bVJm?=
 =?utf-8?B?YmExL1pzZGtQS2VOdXhCL3l4MVBLRW1sQldoMm9zMXlQSEx3TmdpWGhueEVB?=
 =?utf-8?B?cW1vZmVnN2FremtJdGd1T1VFWXFyVnc4VjUwdkNtQXBlSGxzRS9aelBNbjFH?=
 =?utf-8?B?eVdIOGhRN0tNb0MrYVQxRFA4L0ZhT2R4bmRFMjVXcTdaZW0rcW5BeG1OaGZ0?=
 =?utf-8?B?VGVNVmZHY2w2YlFPOWdZZEZidG5hWGIyM1U1RC9nMERZWXBVZWdIc3o3MFY0?=
 =?utf-8?B?Zlo2QkJ1NWJJMWtIKzBLdFhuTlBFSWd2WTFDT0NFS3NuOGlOdEdZZnpIZzZs?=
 =?utf-8?B?bjh0UXlpeVU1c1FaR2E1eGdwYjh6am5uaklUUk5oZzJyOWZWbEdvODZEc0h0?=
 =?utf-8?B?NDJLeVVvbkxBcTBMd1EvQ09TbzFvV295QkM0NWVQaUwxR2x4bUNNUUhvQzJ5?=
 =?utf-8?B?SXREMkxiRVNCbmxVRXh6K3lQSk1TRzM3ZWRWT01kNUN3YzJ3OEdROWY5YWxI?=
 =?utf-8?B?V0pEQTlRM0s0YnpWRUNHc0JVdTl5bGNOMVcwYU56ZzF2TWYyc3RlNFo0bmtw?=
 =?utf-8?B?QjFvWUJRWGVENjE4RDN5SGZZMHdFZVRJTlVrbnhzUStibkZpbjcwQ0tKVURq?=
 =?utf-8?B?dmRYaTFoalhDS1k4S0UxNDR3QU54VjNBVnpOeFhsSGtkQ3NUVEwzaHdOUUhi?=
 =?utf-8?B?aU1DNDBTL3duRlcyQzd5NThiTDhWNVNyclV6M29WS0M3S0VBVGVOOEtUQVNL?=
 =?utf-8?B?YnhpRXIwMVhma1JHUFU3WWsxZFp5MW1pc0dKeXdCdWJkTXc0QlphNTY0Q3Mw?=
 =?utf-8?B?alozMVFRaTNsVGpFdDV4RXFRajI3T3hhRzN5aHVNWU1uNlp4bkVJbExIclY5?=
 =?utf-8?B?K1FJdkVkU3pXUkJXN3NjRnl5TERJc3d5ME42VWJoMy92VVJQRWVEemY3WTBS?=
 =?utf-8?B?a1N4QlRSa3hoVG84N0tJNDdNTnlFV080bE9ZR0NHMFU2UjdxWWdLTFl2bGpV?=
 =?utf-8?B?Ykp4TG1NY1pxYXdMQTM4MGlZMDdqcng1RDRoRlVRRmhJbTlIcmpmL0swcTgw?=
 =?utf-8?B?Tm9xY0xSb1R4U05qMGxYcTA0aFZ3ajUwd0EzZW5YVWwvejN4c0FDb1MyQ3VQ?=
 =?utf-8?B?YVB4KzE4ZXlRMjltT2JYQ2JIQy82YXVPNlR6bTZyclZ0Mi9mbEVmR1hvVnZ1?=
 =?utf-8?B?eVNJRk9lYkFDL1pUeUlwcUhnaWV5Y2hRTGRPL0liNmxudUVvcVo2aFVQY1FN?=
 =?utf-8?B?eitZbFVFOFB5U2h2WW41blFwaXp1VDNzbmdqcjl3UURIVTVIdkMzSlhGeVJv?=
 =?utf-8?B?VUxBK01MQVlnS0d2OG1vMzdFR28rNzBpRTJiaTY1VVFQOVJSR1JmbHgrUkts?=
 =?utf-8?B?ZE4rRVpMTGlCc0ZDamdHa2VHVmFETnM5eTlQMjk5NjIrSkN3My9JN1B0dXBw?=
 =?utf-8?Q?/AXFlkbpni2LtsKAK3W1R3zXZjJO2tWGHaPH7OZEn9+hq?=
X-MS-Exchange-AntiSpam-MessageData-1: FkbhXaDJXQj4nw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a10c4056-495e-49a8-4296-08df5d03c523
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:38:08.4933
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kpxXA/wXNm8o4vtXzcCFzbTcwCtAsmdSn1DElmv152IG29Iu4j350jpc7Z0pdJTrQr583k+0vYSJ6fJv9nA3cg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288

GSP message types may be added in the future in a backward-compatible
way. Thus an unknown message is not necessarily an error.

Log these at `dev_dbg` level to avoid potentially flooding the log when
a newer firmware is used with an older kernel.

Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 Documentation/gpu/nova/core/interrupts.rst | 7 ++++---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs      | 6 +++---
 drivers/gpu/nova-core/gsp/cmdq/rpc.rs      | 4 ++--
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu/nova/core/interrupts.rst
index 505a51cdf6a1..eb7aa8da8733 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -573,15 +573,16 @@ reply or an unsolicited event:
 * A function code that matches the awaited reply: the message is decoded and
   returned to the caller that sent the command.
 * Anything else is an event. An OS error record and a robust-channel record
-  are logged at error level, and an unrecognized function code at warning
+  are logged at error level, and an unrecognized function code at debug
   level. The other known events (GSP logs, libos prints, assertion records,
   lifecycle notices) need no action and get no line of their own, because the
   receive trace at debug level already records every message's arrival with
   its sequence number, function code, and length.
 
 GMC replies match on command ID and sequence number, and GMC events arriving
-during a wait go to the caller's handler; unclaimed replies and unknown command
-IDs are logged at warning level, and other GMC events are dropped.
+during a wait go to the caller's handler; unclaimed replies are logged at
+warning level and unknown command IDs at debug level, and other GMC events are
+dropped.
 
 RPC replies match on function code and sequence number, whereas unsolicited
 events match on function code alone.
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index cfcf3944b1db..d38cd1af751e 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -284,8 +284,8 @@ fn reply_status(&self, command: GmcCommandId, seq: u32) -> Option<u32> {
 
     /// Logs an event, meaning a message that no caller was waiting for.
     ///
-    /// A reply that nobody claimed (e.g. one that arrived after its request timed out) and an
-    /// unknown command id are logged at warning level. Other events are not logged.
+    /// Unclaimed replies to known commands are logged at warning level and unknown command IDs
+    /// at debug level. Other events are not logged.
     pub(super) fn log(&self, dev: &device::Device) {
         let command = self.header.command();
         let seq = self.header.sequence();
@@ -297,7 +297,7 @@ pub(super) fn log(&self, dev: &device::Device) {
             // Nothing to do for the remaining known command ids.
             Ok(_) => {}
             Err(_) => {
-                dev_warn!(dev, "unknown GSP GMC command {:?} (seq {})\n", command, seq);
+                dev_dbg!(dev, "unknown GSP GMC command {:?} (seq {})\n", command, seq);
             }
         }
     }
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
index af8de8a02ab5..78308c9382ac 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
@@ -227,7 +227,7 @@ pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> Result<Rpc
     /// Logs an event, meaning a message that no caller was waiting for.
     ///
     /// An OS error or robust-channel record is logged at error level and an unknown function code
-    /// at warning level. Other events are not logged.
+    /// at debug level. Other events are not logged.
     pub(super) fn log(&self, dev: &device::Device) {
         let function = self.header.function();
         let seq = self.header.sequence();
@@ -242,7 +242,7 @@ pub(super) fn log(&self, dev: &device::Device) {
             // Nothing to do for the remaining known function codes.
             Ok(_) => {}
             Err(raw) => {
-                dev_warn!(
+                dev_dbg!(
                     dev,
                     "unknown GSP message function {:#x} (seq {})\n",
                     raw,

-- 
2.56.1

