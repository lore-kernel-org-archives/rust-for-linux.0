Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823838;
	b=yPA3+qFxSsM5N8ZSBDxEh6/Q9e0C+c+ChBJraexktmGeM4NWtuJQ4n6FgqKJXj01+hT/
	 XgS6DVnwvbZpxloUG4FQIa6R1Rl1/P3M/xPvbtJV2jKllbuEABl88NJ9hbxHF6ypUckri
	 1W6KWivkvd/QfewH89k+lJHYqE3Br7DNHdyo5Bq0AqDl1Y8o7JKnLO1WGHbx+Hbeq1wP1
	 Xww1l/DWYNw1bcgw8ju9W9/oNJ+HzXHhf6pBuTxm23IQ0pkGKTqJhyC2CgYjJuys6LsuA
	 PVIbxxj9Y6XKW/HFPw33ltg73Szt/Jjl0pOOsfsLcV9JUADFZnMtXQbPSSN7jsOLe6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823838;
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
	bh=E8pC/FyPi1+LGAPe9aD7pDGWLwUd0ur8e9k4Z+QMIWU=;
	b=tLSwFvi4kFyF2+TDRyiZmBsWnp59uTxE7Rchx+XzyDvSm8XqAxFBFvPdJ06NLIPcpfTg
	 pU+56hc1CThXEv+t3/mzAy59Ld27qiGlBcNxyJVM6ddYCFsUgOUi9opId1lzbgq2TOPam
	 U5M1Kuw0+HiXtcN/7zG1E4A/zJikQJv+nd3KV/Eyi1Y2zksds/73w8XOk/njIzgsLKyO8
	 GU2NBXAIzDH1bTBst5d+sDjLZNr0NDgFI9OZHAa6Zfyvh+MhQGpps66/Y2PD4AJ5h+c/Q
	 XevWbNEz6sjRCR4G0J3QvFiWJGDeY6Qu+XT+yq5xaRqkWML0YpCs8zl/0H+LB0cvwxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tMPH6ckB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012001.outbound.protection.outlook.com [52.101.53.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9483B606A68E;
	Mon, 21 Dec 2026 03:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9483B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tMPH6ckB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UrlczX1ekDM1H0IatYBuBdpTZ5Oxiw4zGoxx7fp58FjFU1BWH37o8VWSHqZ2/6QFkqsfhz4lJcCWXfmOkYGuwUf0iL8APDG+TStDMeh0TWwq3jCH6SRzGkB0/aseRBvKe65BbBCl9+9pDVBg8LSc3sPcsTzWwMMF8d09G64R6L6gRDDQqRE2DS999IEbTDSlf7PJRIudd1U8QTgCpmAm5/9IvEBrl9kA6Xoo9RMUsTa/QNqqGIqKvTFn9Ej67lhAuCkCrJTv141ms6uUusqE/99e8v3KAN9Vh82RvQpVpX/mzC6SfAV+O8SpK4zts929Dv8RFRKlqLPTFgv4734acw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E8pC/FyPi1+LGAPe9aD7pDGWLwUd0ur8e9k4Z+QMIWU=;
 b=PLo87neWZ3X8bRdzB/+rab5denJnGfur0panh4LcEbfM7esXAp41nRMxB7pEarxSvvZoK3YNttbjRanDcydZSkXffKrOLSDflK9x8uqsnzFpIyUEUqplQx0R3TEJYjPhhVnJ7R04i0QtvoK3UG/jHd2CZPO/jirvpHvj04zlv8nmwEfDw6ME0tOFOq3ni3SJfmgJ0jSOzCYGYcJkIIDVDLs8pIQ/cX/D9UYz4aCfRuAA1/Xfrvs8OatPskMzLzxNsN1YD8ebe7GxCKIS19I2I6//Z5Ep7cfwqUNs+9pnJU6CWmgzs27J9oLH9vaX04C5oB+z3RDtzPwf2xbOEMGQ9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E8pC/FyPi1+LGAPe9aD7pDGWLwUd0ur8e9k4Z+QMIWU=;
 b=tMPH6ckBSJrZ4VkTkMlCMeYTvZntHWPZZhxb/ffVJSDBgyM14Cg5nuli4NDfiytYZ34mnUYR7tr0KX5jfQaQGdfOTx+e3DBPX45ysZGrL0Yq0yi0wiUtPGQXvQfZ85wpO/CcZ/To6wKa0NtZSQk+SFxPvAY4aAAkIA8r0oWmY7KkxEW4BsG37Yt2npBC/b6la0yCi4YIzNcWNAbJziHGdav1VHgO7vAqCB74TeFwJ+HKTltVV3+Xi/n77gFtVvLlG3z+ylsxkTeBhgDHbkMhTcyiiBEUdWKHNy9kdEsV1nld+a0z6x7DIST7gqnbZMnIoXvmQvs6TAWg9P++ijfMIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:34 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:34 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:11 +0900
Subject: [PATCH 7/8] samples: rust_dma: remove unneeded FromBytes/AsBytes
 implementations
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-7-9d65b236783c@nvidia.com>
References: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
In-Reply-To: <20261221-b4-dma-zerocopy-v1-0-9d65b236783c@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Abdiel Janulgue <abdiel.janulgue@gmail.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4P301CA0077.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36f::9) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|BN7PPF9E4583E15:EE_
X-MS-Office365-Filtering-Correlation-Id: 962f9aec-9089-4fb4-272c-08df5f12c5c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|921020|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	TAeii4wOLtREbbAoLgwSrLhe1Fu87aQyvby7gCGdmytIyTS7jPE8AbpjYtg/XmnkJ+qSPBWclijqn2F65kT/sTyhEy2hS5WVY1s0vG8RnymPizCFm9AUSCZM17v0hi5aq8R3HzThasFYwKq1qte96lZP1C0DbpWli0WGUKkxS9bi90jZyjEvPwQ0oQ+HxTjNE8cxV8uVBtBcN2PmRAtRN/Hz8VPHjJNR2CVFowiC22MTo3zMFRx44I1vpgX5vjGckZPCeXeXiF1SGPy4XorJo0mBTjmLhlZx4VGsMXSxDmh+pRK5L6q+RIHJyu2sd1SvzcRdW2sTi+DZcpc1CYr09DSxSHd4g3AyFXNUqRXi+AA6DUz+JKZDHOqc6qmMC9EOSScfCyspz8RKFswzXBNGfKaGoxrSRlk57CxL5VJBXYBQkOsUYXIElcxEdJnr6rdxFcpdrd69gUEN5iqFaFbt/9RzrqORGaXHaLthdGNk6lX+ZWitCZxhGGRuiyaFYdT4YS3XkB32UG9qv5rNk4VdszkjIJq9Cbaa2Tzm1U+rEpFqqAES9qPL6sh2Coi6F4P0gU+gpXpSyHokK8CBQixBAvTJ+hX9bGbtsbQ2Ytdyj9HCzRR7iP6h5jBdX75wUxGiY2xCecZg2WAvalc85BG2vU9QLr2OTZVbaPp6t138/bEr0W6wu8VpydoaNbjz4ch1hdtURphSnWxstBaoQ/MwXQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(921020)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWRSNjJsbWVibm8zRG5DcVU1cDV3TGx1QTVTc2tVbG1qUU5xQjVGUG4zTHhZ?=
 =?utf-8?B?eVpIeWp0NG55eFBIOWhUU3Q4eTFsei9SbUp4dklIdnpvT0NvdWJWd0xGeEdI?=
 =?utf-8?B?SjBvNm53S0E1eGJ6UWIwaHFGUUJoWDFWMlo3MG1KM1Y3MFp3bWNYd2VmNzg5?=
 =?utf-8?B?eGRkZXpuRXlZdEJlT2EzYllwQWtmQ0pFdDEwZHFrR0dUM0xzZENiREk4ekhT?=
 =?utf-8?B?TnNZVzhBbGpMcTcvRHFTS043TEczTDVzY1FlRkhSUnJuK1pWdzZlQ3JTOTlI?=
 =?utf-8?B?S21hd3FZU04xRVE4TUI1bC9oREYwRlgxYjFwNXVFNkJManZaMUlqeXZ0OUll?=
 =?utf-8?B?NnBtWDdBbGliOUN3b3l0bEVBUEFQL3l1Vy9WSDM5eWVZS0ZyOVhaa0I4RHB6?=
 =?utf-8?B?U1NPWm5CK2FNMEZzdlRQMEpwdXlYRmluanhqTXF3M2JEV3d2ZTZscWpEYU9U?=
 =?utf-8?B?VkZLVmhHbGNnWHErdjN0aEZTd29DUEVud0N3RFNoYisvaGtIcmphNUZpM05p?=
 =?utf-8?B?WmpLQTBCZzdHeWR6UnZVM29yMlZxZlRSemdRMEs0ZkZ3bzZBWSt4MTRSTEFG?=
 =?utf-8?B?anFxQU85R2FQZ3JmYkQzUFVNOW1DZTllbDRUa2w1ZjRKY1ZFeXNuOFZYYzhx?=
 =?utf-8?B?WkZSTTJpR2IrTzVobVoxUjFoTW4wWkZyeURlR0k2WFoxYk9Ma1dVd2ZCMkRG?=
 =?utf-8?B?azU1RXpjdzdtdGhyZys2U2lPdC82bjlCcTFlOTFNbHB2bzdXMmUvQk9JWDNr?=
 =?utf-8?B?cjVHaGdiWUVGOFQxcWc0bmN4SFRIRXJaTnoxVlYycEVoTGtPYmtxYnl0VER0?=
 =?utf-8?B?TGZFWStjNEJWWHdHZ01nSDVzRlllSnE3R2lWQkhkcGV0WnM2STVjOFowREZk?=
 =?utf-8?B?ZUVBUVVMdmNWZmh4N0JQUTZyRHhCQTMxVkhzV2FZWTREN3h6Wm9ZY1JnVVFN?=
 =?utf-8?B?TVFJUU9OKys1dE0wL21haHlvcHpsbjRBQ2I4M216K2pMSzNyTGhERHIyU0I1?=
 =?utf-8?B?OThDVlcvSDZyN3VpSXY0aVNFQmVSMWtEd3dTb3J3NkV0cjVZbXh3cUc3cjRx?=
 =?utf-8?B?bW96ZHdxWGtVOGFjVVd0djlpQ0VqMTg2dHlhU3Y1VFUreksyYlNvWTMrTjVY?=
 =?utf-8?B?eDQ4Q3RQZnZvMUdRbnBGNGJGVDIrMkFGUm56QlZnZFJHNU1HbnZtbWpOQjBu?=
 =?utf-8?B?NzJoV1dhRFJiNklNVlVrc2pzbzhhVTMrMVdPMUlOaEFUY0tlcDBhVytsTWln?=
 =?utf-8?B?VXVLVlk1UUdZWGgrcElVYkhOZGRLanBvc2Mvc0ZIWWZJU215VWRDeTVKV0Jq?=
 =?utf-8?B?Q2F5c0NhOU9MOGdndVByNjZWZVViTHRDdlRCS2V3ZFZTUTJmMnM5YXFyZW9Z?=
 =?utf-8?B?ZWdIbmQyWkFES2RacnpSYlBrSWQ1bUNJTGwyZnh1dUxybUNsQlRoeWU1TmE3?=
 =?utf-8?B?Mlg0RnB1VWdkeXUrMS9HYlgvRFpzRUJGTi9taFozMnlaWkpxYTUxV0lQMHlm?=
 =?utf-8?B?VFVNVXZ0d1ora01LMlZJOXhTV0o3azBFVmlaNVFnVzBXVkJVVlVBVmRlZlY0?=
 =?utf-8?B?Slh3YUxQWWIrcU56WjJKSnRJRkRtQmxZY2VDMUVacElCbGJSN2RYUU1iMWRj?=
 =?utf-8?B?UTZTYWsxSFhjNzRyUGdXQm9aS1VySG96aEg3OWl4T280R0xwTzl3OVpJLzA5?=
 =?utf-8?B?dGRGMTRrZTFMQ0ZGN2d3WkphdGFWTlhLbWpKbkJtUVIweEF1aGE5NnJCSU80?=
 =?utf-8?B?TmNoREFaMkF2L2dJTkpjNmxXNi9QQkttYkpiaXliT3ZFSmxBNVprSVN0Q1hB?=
 =?utf-8?B?V1lpdVcyYWtCbSsxWXErT3RaMWVCZnMxV2Y1alR0ZjhUSkVWWGNvbzJSN1Rs?=
 =?utf-8?B?WGxKQzJuK25MNWx6TkgrS2x5Yk9qRXNPa3grc3B3T2ZkTS9DVHFtQ2ZYMllT?=
 =?utf-8?B?N2NVVWphQUFXQXNIb1hRNlpRQVI2ckRweW96VVFwMmVGNDR5ZjJ4bWRVVHpI?=
 =?utf-8?B?WDk5Ni95Z2tVTUgzaUg3UHdzWktQZWpmcXVRZWh1YUN2WWQ1TFR5ZTVOdlhJ?=
 =?utf-8?B?S1FqZ2kzb3RNYnkyZFo3WXN3US9WUGFFaFYwb1hZNStvSzZrQ1hNUFhwamx4?=
 =?utf-8?B?LzZ1RW9aQjVaeU1mL2pBaysveFQ2T3dXTDVvZVhlNGsxNjVDUU5FemdsWE92?=
 =?utf-8?B?Q1Z6MTdpMFdWVlFhY3lkUU95YUcydERPZGlJZE16NFJuYi9XM3hRV3JoaTE0?=
 =?utf-8?B?MUdSVWQ0RkdhZWFRdkNtWTA0RDJLSDljOWFFdTdHYVJESklFY2Q4OGdsaDlm?=
 =?utf-8?B?V01RZStwZE50c1ZnMklCVzJTdlV1TzBZeFFUUFBDVWUxLy8vT3p5RWhlNXZ6?=
 =?utf-8?Q?nZuqPXpm1Gd6LSBa7KcXaqYNmh/fdzuQo3Id29FKnmbK3?=
X-MS-Exchange-AntiSpam-MessageData-1: 4lD3Uo62jsq5nw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 962f9aec-9089-4fb4-272c-08df5f12c5c0
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:34.2977
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: guBjnY4LO0CylmKwQmcBoaBLZtl0Daw2JyDTkuGFOB5hR9xNiiwnwJxWYxQq+l7WxwfZr04I1K/EnSwHyHNVYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

`Coherent` is now fully switched to Zerocopy, so we don't need to
implement the old `kernel::transmute` traits on `MyStruct` anymore.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 samples/rust/rust_dma.rs | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/samples/rust/rust_dma.rs b/samples/rust/rust_dma.rs
index 804d55a63005..c58a718a9b4f 100644
--- a/samples/rust/rust_dma.rs
+++ b/samples/rust/rust_dma.rs
@@ -58,10 +58,6 @@ fn new(h: u32, b: u32) -> Self {
         Self { h, b }
     }
 }
-// SAFETY: All bit patterns are acceptable values for `MyStruct`.
-unsafe impl kernel::transmute::AsBytes for MyStruct {}
-// SAFETY: Instances of `MyStruct` have no uninitialized portions.
-unsafe impl kernel::transmute::FromBytes for MyStruct {}
 
 kernel::pci_device_table!(
     PCI_TABLE,

-- 
2.56.1

