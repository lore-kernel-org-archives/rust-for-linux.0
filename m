Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823826;
	b=kwLlAZ3L06zvx5PhFiq+lVu6X/ZfOw0xvE3WHafozRjVFGW85emsMleyUV2w9O2CapFI
	 ByK/fhd15jYSRaJtjhmrGKjolYNbjfrzEUp73Yysh6ozlexhSUwd1CkicnkwkkaQQ9Wil
	 GYXQjmXCwZstl7Hhduz9eDUWPFGx21sEgE4Df7OavBrjAvD4bJJR0efdZtU8wI18ylPBT
	 3Y42nWA2hi/n7rVfVCubWWnJSJzbGxfk7q5Bov8YkPCVJvlZnkF9z/L9dDBBQX62I8vnj
	 7GO8+j5fHeVKYb60TwSTWu5xAr7cUTdGNFWxM4NjB6ZxQ5X+bT9wahHBWoioxRtQz4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823826;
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
	bh=ZR9s6jbdeCsqgF/dwafecAK9fAvhxXVhwz3p6WNLPQ4=;
	b=D5bV6w67Bzcs6zjmzPMo5H54pqP3QG91S6BW6cRohwNmopjF5Iifx2hvUQSeIZbw57O1
	 QEXZYIJJV+0J54YZESpaN6EcxgiFdsieMxmQG/DxyFJsAizpa+XoSkQ0clY76z3fq/mzS
	 p6TtC3uKjU5rt3Tqh+JVplwv+0F6uS6/xFo242s3IP2z2CrsCAHY26NYJuuVaJEMysRuE
	 mH8dmzlaU/CxtVSfo8WPd5ICkCnH59PK2Jv10ahttNDI6xrBTeEBxdqmzkDb3YLFgXeMl
	 FZhUC9K1/H3Eyj5M0x7HN2YZXbkqGMezQMILvrzHdDWGqlA35XWa456K8kGMDsr1X6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="o81osus/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011036.outbound.protection.outlook.com [52.101.57.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F87606A33A;
	Mon, 21 Dec 2026 03:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F87606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o81osus/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pZ0+bzZQGf5E8uC7EDai7u+bpnkXEewv5iGADq0yYrRed52C408aB5b3A25LALoNl0HqgPpIo6v8IlKOl+2JJ7Pf4rma92LrEiORS8tbqvdw5vJgajskkHZOCjUq3PjaOdFSjDLwxDqy+4fTshcXIyDJinAFtXo8zlvmLScpq9JHDDwiekquW/5sj5UCLkyoQN8xuAxZ3o7hGOCpu7JBW4Y9QHDGSzODBBIO6tRe7b/PCUbb3YciDcz6KdhtzUlUaQwf7ibbdEoXNULWzFrCkqzFNbwrvWRBCz3GPx3LZTBF5ZmYzV8gBWNZkR7a4CSqCpzaM+ZPFtvY04t9NyshAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZR9s6jbdeCsqgF/dwafecAK9fAvhxXVhwz3p6WNLPQ4=;
 b=JaXwxPTda+IGsJT7j86AYn10uwJTooWy51jFGBDR8NUk2S8R9owXWEUNUNDKUSrBB68VENVYDWXZhN8D0Mffbxp+UTF7IbNC7gw2s6A2nnrVYocR6L0y1WXVDEmMUla+wJhFJ0Y0mdB/qLa/7m/GbfoZKfyVSlky6VWkKD8xpLbIKWTblqgxi8MTP6NuBZXFWRFTM2I2iFMHx61znQ+9VGHj8nkTsUaCjsGIE2CGyoYgSlNaASDeQKVz53dRH2rSwsxNroLRXVmWiUH1teGX/7szqysrw2IVxTifKvCLd6q4G1pUx1lsfAGN6u+5mEIHG2oPeN0hhly7tqapVkNhfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZR9s6jbdeCsqgF/dwafecAK9fAvhxXVhwz3p6WNLPQ4=;
 b=o81osus/y0eDWRwN2WzdI+bHp2nvrVWoXyOEzcEXd+jF3W8GZ43jUUAH9tl8h6xDruw7BbuLESMrLJ9Toehaf8OGXz5CmFMSVfMA3fsIDC2222oxsPxq+LuhAba43x91W4cCEi657eNe5Jmz/YZOV4zFjS3HOqXQ7tTwG45f/uyrvyFTavOYPHrf3lGqPIoh4bsY8Dc0+dGhD7R79nu4C7r/wMEzeP3JX2ib7+FBqe6+CFDofp0JLepTy2XFgQvYgRixFlbQXncL73HpZ5eaNYIeFQlVDBYzIHytnyRZJnBQbfbaAAGLm+/xvubFS52nWoIe08Sennq6t3rpReTNCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:22 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:21 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:07 +0900
Subject: [PATCH 3/8] gpu: nova-core: enable
 zerocopy_derive_union_into_bytes
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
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
X-ClientProxiedBy: TY6P286CA0034.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::15) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ea2d31be-68d6-4376-da30-08df5f12be10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|3023799007|921020|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	inyFve+fn1Vs4GEdgco/I7XS1fj31BpyvLMgo4GxeMkM0+CPkx4d5zusMpvEw1yKOoEIbwEO/+VkUUfzMkCoLLHKisFcXm/AGqi61MAhz8yp0CMMgdsSowfzV6uf9ndJE439f4HNhKa+qZatU1UsM0KRnU4qdbZjGyV222m3L813Dey0r7Tp4EI88+KGQwv8KQtVXZ1hxN4cIjUZ2ktI5AFqXslKYICkZxwLKzhhRObOtK7xlMuv0n/fUHx80eD/B/RWffJCyQVXcxt4N66cteXc/m0dYV35Bec/Fx7AAVlFYVkb3ba85Ko9mL+nX3s10V6U9FVj3Brz+Y787ynixj8q86wlqqjewdOkzZQ52d6QJxGkckfz2zyrCcfonC2aIsi52PQYnuQ2hiPsGXVaFYGarDhDWiDTZlu6QAsPoaSC69rsz0GcRD5gjHag0hSOJttii0OLn8CoIMUYG7vwSJeJDPomHD+RnVvXqWubxIVwpnw1bhx6rDj/MBSCbQukZtRFmkAVtogoDe46d7kVc3MAUwKlENN4KBybUXP8lvSnj1GDxHzZ4pXY2BhvnAtjTfbFnWlR8kRkzs7Jzfu2KLJeRxx2nPRMNHEKyvyugc51Q/NiJRoQXNF7sFfc/sk43/1GCb21/v0qbgaMwQ2RfQCb0DEjJlTPHrmhs/BfthIIoMqU1wimcQAIvi7oQZbaHWjDSTQ/ueyWLgsJKW1f7g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?elV3QUx4TWtIOFcvZEJqY1M0UjNnenpMRXVCM2w1TFpZa0dYdS9mUHNlMzZQ?=
 =?utf-8?B?c3JCL2x1VUQyRjJyK0hxZU16UkFxTHZWT3hTUzB4WUNxak9xdDZaQXBpdjBH?=
 =?utf-8?B?aGZ0Z1RBY2VHWlp4aTU3dDNYR25IV2laM0NMc1AvQzlmOGZia2pSbC9mUVdZ?=
 =?utf-8?B?TDV1cmZjanRZam1FL2lobDF6SVd4czhSeGxlc2JhNnlvcm5Ybmd5b2l6b0U2?=
 =?utf-8?B?MTNabWh1YlJOSFNBeUFmVStEalZqb1MzeStoMm1vR1k5ZWRYaVNiKzI5TCt1?=
 =?utf-8?B?SlZjOEJJZHBreWNsSlM4M1VJQmQrdHZ4K1F1bGp6Q2xSSXh1TmhJZzJJbzdM?=
 =?utf-8?B?TmozRkFxR0FQTURNQ2ZhSnk4Q3pyK2FSUkthY2YwSCsyRkRVcll3SXJDNjI0?=
 =?utf-8?B?dFQzMk9oQjJxQ2RKV1ArbmpaSEtuRTM2UXkrZXNCcEhEMld0SUZNVUp0L3lr?=
 =?utf-8?B?ZS80YkpaNmkxYkVLRTZiVXhlNUgrTC9QTXdRS0FqZzRjeThFMXg2RnBYZ3E1?=
 =?utf-8?B?UXhPZ3hMUE5BRG1SaUp0SlJJSTNqaHY4eUtJZ2ZoR2JuTTVMd1crM0lJSmw4?=
 =?utf-8?B?dlFXTWRrWlBEdzBiWThMem54ZFZnOS91Uk5taVF5cUZmSDBFVlRpQ0xHbGpu?=
 =?utf-8?B?azgyT3hzSThNMkVFRVlPa2loNVVJM2JUK3BRTXRNck5QcEdkLzllb1hRZmdM?=
 =?utf-8?B?YlZBcm91TFBvcitUdHlpRzVHNkxaTDgxZHlYcWt3MWU1RjI4UWIwbmdMOXFu?=
 =?utf-8?B?L0hNQWQrMTM3bEl4eTcyazZOSU0xZFpFSmR0YjJNTmQ3VS9aWmZyYVlpcVVl?=
 =?utf-8?B?SmNhbk50SVZtTjhFek1jVXBROFhKbmNLMHBLU2tMMVVpSnNxdEJlN3l5d013?=
 =?utf-8?B?ZTlNV0tHcXNTZUt6aU5BT1JWcmZiODZUOUNndGZBZzFQV1lDZDkyUCt0TzZK?=
 =?utf-8?B?Wm5DUzQyQzhZc3VhZW5ib1BUWHN0dGVoaHh1MU81bjQ4dTBnMVBjOW8yZ3pF?=
 =?utf-8?B?S0U0QzZFSWVUMUNKbno3alJZRENKSCsvMzdoblJwL2M2aXV5ZnY3WDREYURn?=
 =?utf-8?B?UzJrT0g1d1oxNFlQUXVVQnRhL0ZWTGZ5TkNmeGMveGU2a0hjSkltYkFwSjVR?=
 =?utf-8?B?aXZVdlZHYjRaLzVUSndteGFRTmtyUUdOeHMyeCtlQkR0dEhPa0tYU1ZONFRm?=
 =?utf-8?B?TWZOT3BFNnFmT21YWXFhNHdLRURFejlicG9mZURWUGxQaTA5Q0pNbGR4cThN?=
 =?utf-8?B?eXg4Vldvam9SemtRRzhaTmJwWE1USWt0NjJUTmc1M09wQTZFN205RUZJdDNK?=
 =?utf-8?B?c2Q0UkhpTzRZd2V3WW00OVNzN1NFcFJEZTV4ejQ4OE85Y0owdG1BRVlCNld2?=
 =?utf-8?B?L1M3cy8reXExU0MvMFd2c053bjhlSVk5VzZXUEMxZzZ1dzBkUGozYW5zUU5x?=
 =?utf-8?B?Y1VwV04waTN1VGEyZU9nVzlqRjA1Uzlja2RhdEttQ3BiSzhzbjlkVXFncUVV?=
 =?utf-8?B?NWc4VGJEV2R6ay8xUGhFU0grSHhpYWRjcFFScEVtNzVDUjlNVC80OGRKcUpp?=
 =?utf-8?B?Q2JuamtBV1R3WlF0R2RMRWxhK2pXYkJaTHlkNW9mOVJGWmJpZldzYUlMTnY4?=
 =?utf-8?B?dFhKbW8vM256T0VyTWhzeVNjcGNkYW96cGI5bnVOV1BVcDR6NVhCcVY1cjdM?=
 =?utf-8?B?NDN6aXNjYlJrQndJSllWRU5QOFFidUt2eUlnSUVSZytUMVY1dXhrSHFBOVJF?=
 =?utf-8?B?OHlKdmE0cmdMU1MrZkNHcXlBR0duK3Z1U3JDY2ZONmxkbkZaRnJYdHBQbWM4?=
 =?utf-8?B?cHVRbFJMaTRmUk9RanlEb3hPMXd3VjY2VnVEdzh4eGE1TGtNUlgwZS9ZY0xH?=
 =?utf-8?B?TWsxM2NDaE5DdXQ3ckQxckIrNU1MeGlFL0ZyK2svYmk4WGNDR1BtYUE2Y001?=
 =?utf-8?B?M00waHB5K2RadjlQUThZZnFlU1c2TnVwRFJXNWd6ODlRTGdWejN1dWZ5SFVr?=
 =?utf-8?B?bVdmZjFzWEUzSk1KZjhqUisvbGJxTGVjaUJHV0FzQXlWOEFockRsZWtsVS9q?=
 =?utf-8?B?QjBWRUp1dERaWEhYMnVnTVZib3dVSjFiaG5hRWpFNUwvWHVlSG1UUk5tMysv?=
 =?utf-8?B?RStRVDVWSFJTbWw3YWR4aVIrQy9PZVRDbUYzS0hJY2JXRFQwcUFwRVpWak5H?=
 =?utf-8?B?bzdpWlNmVFRiMCtzRUc0aWNUeE81ckYyZk1wVnFLeGRsMHl2Q1llZXNEZ0JU?=
 =?utf-8?B?VkpUbnJNaG1uOXBENFdiSVZWK205WkZrcjhISmdTZkZDclU2Q2NqQmdNdlJS?=
 =?utf-8?B?SGtuYlQzbHJacWRDaFMwbkRlWVkwRllPS1AzTGN6MVVKdXNpS1ZZNUxHZjNy?=
 =?utf-8?Q?AMBMG9ueA66w63XxYVUMCf4rc5rEs82zE1PS5sKna6omz?=
X-MS-Exchange-AntiSpam-MessageData-1: 4QZFHe+eBwQZoA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea2d31be-68d6-4376-da30-08df5f12be10
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:21.5560
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZVWIGaxNRKSVMRUYq+TL8SCnANX+WCViP88ekBPs2rPZItuhawdvcMG33WFH5GrHYjbAXSPKARfclNWvyG/c4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Several Nova firmware ABI structs contain C unions generated by bindgen,
making them unable to use Zerocopy's `IntoBytes` derive. The
`kernel::transmute` module did allow us to provide an unsafe
implementation for it, but Zerocopy does not.

Enabling `zerocopy_derive_union_into_bytes` is the only way to switch
these types (and the code using them in Nova) to Zerocopy. The reason
why it is not the default is that the rules for unions are not
formalized yet, but it is believed to be sound on all current Rust
toolchains, and is actually safer than manually implementing the traits
since the derive macros at least statically ensure that the types have a
safe layout (no padding and variants of equal size).

Thus, enable `zerocopy_derive_union_into_bytes` on nova-core so we can
complete its conversion to Zerocopy and remove all the unsafe
implementations of `FromBytes`/`AsBytes`.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/Makefile | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/Makefile b/drivers/gpu/Makefile
index e372fc02139f..aedd16a00a50 100644
--- a/drivers/gpu/Makefile
+++ b/drivers/gpu/Makefile
@@ -57,8 +57,10 @@ $(obj)/nova-core/nova_core_exports.o: private cmd_gensymtypes_c = \
 		$(obj)/nova-core/nova_core.o
 endif
 
-# Output nova-core's crate metadata for use by nova-drm at compile time.
+# Output nova-core's crate metadata for use by nova-drm at compile time, and
+# allow deriving zerocopy's `IntoBytes` on `#[repr(C)]` unions in GSP bindings.
 RUSTFLAGS_nova-core/nova_core.o += \
+	--cfg zerocopy_derive_union_into_bytes \
 	--emit=metadata=$(objtree)/$(obj)/nova-core/libnova_core.rmeta
 
 # Allow nova-drm to import nova-core's types.

-- 
2.56.1

