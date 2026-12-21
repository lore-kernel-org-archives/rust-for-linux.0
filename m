Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823836;
	b=e6D1+1fnm+DHZbmI/ful1mBW2E6v21shEiQIt/vuBq64s52pXF/CKhr7rsyJVcgop8MG
	 ySquWe6+tt6cuLzcfoqLobVwctvpwhsno81L6RQlxm6yLxGb/+zZ7ejUavU9cPINTOV/W
	 C3XCUw/wPRwmq/5hbfcHHUJZoyUFfBXU13vVdVPEr7XzRxpaa3KznugEnVeDBU2Glwqjj
	 f2/VkWLQxdOw5VV4cSVOUGUzcddIH0yYMpOzP5NpnCYUFhBnep0mIQhF3As2SiaKrWMsS
	 qR/ECoFZfP9EWXeiu/CVxWpHZKG4CO7ZSMGcOD+r/5iloQEz4tCQVv1dxhzOttnHrAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823836;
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
	bh=ckT1O+SzT4dduUP6Ahh6dQSJSruEVGB8PJVAd/8eYz8=;
	b=b3IB46ko026j2Gk3x5z8SNiAHkpvhQKdGwKoqFu/y0Ayu51BYsXPWl6PUk4h+ogvnGHu
	 xA86a63wdo1tmPeaR1aMjY/K5LQSFlQVm8qSQeU9VxwnlVCchA3TooY8R8AKaLhlHZ9bL
	 e1fpM2oRADReHvH3x7MovvD8+HNv071SAQHuR3pnLgoiGgiVXZuB6eXxAwc/LtHgmu8oZ
	 hXd8PCE5MnWvyLcPXHeZtXRt279DGKn1owrPX35pvdPQzWwMgtC3CnG4p28Y2ImjXYhaK
	 fymN/cB39vLiEiPBYexfm4Lf3ZoVut/N3NneZvD5tDFXSrqvsykyVa1KsDfmK+qVTIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AvnoC6fM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.62
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011062.outbound.protection.outlook.com [52.101.57.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC96606A68B;
	Mon, 21 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC96606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AvnoC6fM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ar9UQt7AVpL2eeGLx/yXf5fjWcUTRHGqJ53jIPsCmJdT2XZp16jvTyOUbbutp6c9PJDkunDuLDqZp4kcD81GfRq4Vu2vvF7HzP6CnQnAs1C1LWTYueofFMcya0V9haZsPoqr3c7WylosgAGyZ7HymRBvfLNK5A43FjajFxQ3UE7yQ/aLhlQZtLheWSQmY0Ag9kySMTOQB8O5l+BElI8A1mGmod2K1e/D+2wFi1sbjAeZntovdhnr7rDztLL820usgUIOW3rt88beuW9RrItajDd+cuwRQd2cwUN4PIMLP35qlOifgMQWI5u2ykLb7mq/tjf9Pe1cPIX4pK+/6fwBhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ckT1O+SzT4dduUP6Ahh6dQSJSruEVGB8PJVAd/8eYz8=;
 b=rK12mGcMjqdqB2pi9wKmLTT+pMIKBDWiqa37ZYmabak263L1ry17mBAr6TyHO+Ds9BxL/9BjePSPZr2q9rpPiU5gxkuaaDqxNyCQEZqW0QwwTKPfrJlIN5ZUbNaFEP+88a0NhKsZ8GkQGu76fkIiQ5nnteeoBL/3E+1oQ3EWC8HsiuHItPJbT90ND0dEX6ZgbqmGpVBqXRuyti3A5udxoqZIvqDLAOgP/9conUIW9opzetKdCwhqQD19G9Wwb5ma1RClsHFSXBM4lTKdu6o/bAmAxzYDMpSYwCpWCa47H0ByX9EVHndDi2GU/r8ZbYhafHff+/KCIbfC6F9ZCH3hqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ckT1O+SzT4dduUP6Ahh6dQSJSruEVGB8PJVAd/8eYz8=;
 b=AvnoC6fM7YfvtxMEnwb6V4Pu222Z2I2ND8xZUA1W7vAze+2FqlNbfR/K+l4Kv6hgXDY6OR6sQ+jJJe9zuQuwuxO8d++bJnKo3PY+1are3W03eJcAYkjhOsZ2/siRXbXJkaZ/1PHua5yH49voSQHF0TkLA9bBm1EqlMrKZqOKO3cDCBAVj9D1bEhMdN5bObHBNi71Ct+AxKVT0drmYbe5LVD4UCM5ZtJVFHMD9nbga54JY1Lqh1+JwTOQSePhAoOhFNZqADYL9P9pf/Rqgrt41LxZcYIH5SyVZAYCROI5DH2iwcqseCAao5hbvtJE0i3kSKHtrW09/oUtFvuLIEZ7mQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:32 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:32 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:10 +0900
Subject: [PATCH 6/8] rust: dma: convert Coherent types to zerocopy
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-6-9d65b236783c@nvidia.com>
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
X-ClientProxiedBy: TY6PR01CA0040.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::16) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 48e4fb19-e218-470f-51f1-08df5f12c46d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|921020|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	JOG0+sgBReiIQ4J7kOhiWZVy9j/cloBaUDop0L7KNbDgLsGXLxQqSNEGMI7shsK7PfzgglzS+ATOX0Ct8hokG1TIanGAFx2wXwdLxmrVcAw5VDp9AeU/IvnJ2S37IccgMBPbYnkUT+lLXwSIbW+ZAkkVuvM7h3HzAOeEAV2X94NcmB0mw647hnfInxOFe6MOhFIYTncbe7ftkxiFIAMaZJlBDLVgy/kLN22gtD5uM7jpUtWV0BJcL0uAnOndpT00xfQYZ9TYesTgaBE6bvm8wy585wGBvANsJeFTVxsGI/3k4zEd0QnvlrHE4M7yl/DMeo/jQTT/UnUORXECRYswJcbNU6qvG/xV0HBIHff2Ip7zaZ8lQKeES3Br+0vBD4wnYNuQo+6oI4rvyhhZK05mCSzbp1lBbxBFoB7yaINFPqOVdsqxkaUp4psH4baOZQ+1J74ziA2hJK0GT6X23FtFQ+V7GdQrccLrhbzgyVsASXg3PBY9OGms3maWUsdSvvyNx3qum7J7Q8gX6ak83E0wyNO+TqBQET0mRBHfUqlL/Jr/3uqpx4KIhWMB/QjyuKbKOFhOGwqzoVz/jXVPvfIM+PpIQdj8JU4tUc24eyCFrmK093KBYvk3azF1vUuOmyOq5d3abPzDJsdXfDAfRVGOjNiNOPFxgDEFy/JxUEBnklLcNsYU05qwV923rMnVyRZOhbwV/Jzc4PxS48ikyslvGw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(921020)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnFCRDVxZ1V3NDY4U0diMjE0eWdxdGFJbEFHN2k0OStVUTRpMTJQSkNoY0JK?=
 =?utf-8?B?eXFqYjNkdngvTWk2N2lKK2QxdzFOYzFNUmd3cjI5WktnTXVVOG1zbStrRG10?=
 =?utf-8?B?Q2MrMGVyZDF1Nlp0b0VBNUhCRi9jaDdhbTV2YUdLSlpKSUxFdkZsWFc3TUM1?=
 =?utf-8?B?SHUzYUJTNXJFTnFGd0pBT0ZjNHk2YVZLSnpiSkVTdE5IazUyRXBiaWtnVDVz?=
 =?utf-8?B?Qzc5YXF4R05vbkcyOG8wNDdZaGU1akRmTXdBSTNQNlZvYmdQQWtIUVVHbkRz?=
 =?utf-8?B?OUtyWkRRT0o0N0wvN3RnTHR3T3ZubTA2TUVxS3ZrNjJhQTkyVCtMdTQ3blUy?=
 =?utf-8?B?SWc0MFF0WjRMclM3VFgrays2Rk50ck1hd3M0N3RFdXZKdG5qRC9MRDRwVmls?=
 =?utf-8?B?MFlZNFFYLzk2ZWR4OVhqRnBtMVlheG42aTV4Nyt0MHY3QVNiYnY3cnpUY2M0?=
 =?utf-8?B?R2NhMHFWQUVtYWZHWU0wUzBxV2Y4MUZTK3QrQVlRbTlVdDNVNVZUdzY1L1E1?=
 =?utf-8?B?Wi9kQ2QrbzRwOE5YTGNucW44UXRCOHM5TU9uRU5oRHR0Y0c5eVNaN1JpVEp4?=
 =?utf-8?B?YmdqWTZhNjVtTFBtaVJDenVLQjE4RDFFTE1hWlUyckhVUG5zcXRLaEZZRlBQ?=
 =?utf-8?B?VUtFanVDY24renFweXNBdWdiZ1ZVOG85LzFLdzRWZm9RUm84dVVjY29DbnlW?=
 =?utf-8?B?ZG1FcVdRM2o5YXlrVU4yTFVmdFd6S2RCb1AxdXNGSHQ5YnBOdEJ6NHY1RjFC?=
 =?utf-8?B?d0k4bm1kdFY5djZoRDR2QThlS1U3T1lUZytLbDdHbFM3SXJFTlpmMkdxeFkx?=
 =?utf-8?B?VFg4NTY2MnhqenJ3Q0JVckpIdkttSnkxVzBZRlVEakVudmVBaVFSYnp3elVv?=
 =?utf-8?B?bllKU0FYck1aL0F1TE1BQlpRdmJYNzF3T0tmenY3WE82WkNlRTZuVmRWRU1y?=
 =?utf-8?B?QmhWMjRoeWV5dHV5eDRvYlQ0Q1cvSENPQVExZ3pvb1diYlFIMmpzUUhIUEtr?=
 =?utf-8?B?NjZnVytXa0V6RTFKby9OYnRWQ05adkMrRDRmQWdYcFBwTE1QbWo2UVo2ejRi?=
 =?utf-8?B?QWlPV1JBTFVUUk5tTWpCK2ovQ2Q1QnNLNlVzMnp0Y2h2K3NOLzVsMDUweVow?=
 =?utf-8?B?NXBBSGZpaFk1cXpuVlcrcUZrbnVkWFF2UytjUlN2c0VBa3ZKbjZueEorMDlC?=
 =?utf-8?B?OTc4RDZ5R05YdjVpWDhEOWhsbXNxMDVwSWI4VjZlaWdSUHkyS3EwYmRwT3JH?=
 =?utf-8?B?RHJUVU9BejRSQTJBR2ExUENnNUF2QUtPL21jdndjNlRtMjkvK2h4OWpDMERO?=
 =?utf-8?B?RTBJa2hpbkE0aE44TEF5SFp0Y21kbG82ZEVsY29pSU4wSzVqeG85USttMk9j?=
 =?utf-8?B?akhUT0NWTzNYeHN5T01YT3JhNnpBcHBKQ0FLZ1owR0t3dGoxMEVDbDFIcFJZ?=
 =?utf-8?B?U0pTWHpFaWtja3RxenpMbVhIQm1TRDNVOHpjS1NPd1hhejNNZ1FFLy9mMDRJ?=
 =?utf-8?B?RGRBMmpFand4UXFvSk9RZWNuRk9uZmpRVzFXME1qN3pCMHhMZzF6cTAxTVJZ?=
 =?utf-8?B?S0tzTXRwN09TVHRLRFhqdmxuRjlqck8zcmRyaER1MG1iVm5wMFdPaFE0UE5u?=
 =?utf-8?B?L2Y1VjNoeGN0RkVjWGt6OTVwQ3JiT0NGOCtIMlkyem5pblIzS2lFRGZuWU0y?=
 =?utf-8?B?c045UnhPRGd0aUQ1U3pqUUJiTjJaMWRYMWFyMkRUazRTZWZyckthRkNSSk9C?=
 =?utf-8?B?T3B1NEIwWWNrYis3UUhjSWVQUkhwY0dvZ005aDk4dTFXSG9leS9sUlF0RjVo?=
 =?utf-8?B?Wlk4Nys0U0VUcGwvVVF5WWh6RC9paUpYMzlHVGhacnZIM1l1cjZEL3hlNkNi?=
 =?utf-8?B?N3NLVzFDWnpBMlREOGJLVldnTDloK1ZlTW8yM2U5bzFVbHcyYjNtcWw2bG1Q?=
 =?utf-8?B?eERoZ1A4eDNHWEhzWGJJNjVCWVQ4b0NuNldUVnExcmd5S01NYkVVRGZkbmhW?=
 =?utf-8?B?dHZXTUhIZUR1cnIxcU9ZQWlsNjRUQU55VUdBaWhQRnhXdGdsaXJPbmVRS1ZY?=
 =?utf-8?B?c3FXbWJpWnJHRTY4WHg5MVBOMEFKUXZPWDIrYXU4bjgvUGF5Sno2RjdESnZa?=
 =?utf-8?B?bllOYW5lMFRuRkRPc3M1MmxwckdSa3BOdk9HWmhvSklIbDVRdkkrTW9GbEtT?=
 =?utf-8?B?VVlGbVBtSlZiSlRMQzI5MjZTYUl4V1VPSWhscEJsdENsMHhQU1lsWmNHdzlO?=
 =?utf-8?B?Ukw1MXNpeklyU2tBMmJVTVNydG9qZG5QZjJGRkZnblBRang4aFhvSDBzVjQx?=
 =?utf-8?B?Y3F4ZWVQSFFyQ01RNkZMZDRMUUlEa1FGdGZwWmNGSDZuVnVzT1ZPc1l0UjB2?=
 =?utf-8?Q?qXd3bKkFJ0bnr5EjPwbJOTp0+pl3ndqm67jp+OGTuKKF5?=
X-MS-Exchange-AntiSpam-MessageData-1: O7opJEa9EwjXkw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48e4fb19-e218-470f-51f1-08df5f12c46d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:32.0756
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MKm7z5+AYmBzvzTaATJt9LPKW7CBpviuSlJrn98n4o+9zIMp0S/kiPQfvAkqVSYVmemPMkwzLmeKTwkGTTKD3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Now that nova-core is Zerocopy-friendly, we can convert `Coherent` and
`CoherentBox` from the `kernel::transmute` traits to the `zerocopy` ones.

nova-core and the DMA rust sample are the only users of these types so
far, and are both converted, making the conversion possible without
breakage.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 rust/kernel/dma.rs     | 28 +++++++++++++---------------
 rust/kernel/uaccess.rs |  2 +-
 2 files changed, 14 insertions(+), 16 deletions(-)

diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3427bc..2de520fd1535 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -24,10 +24,6 @@
     },
     prelude::*,
     ptr::KnownSize,
-    transmute::{
-        AsBytes,
-        FromBytes, //
-    },
     uaccess::UserSliceWriter, //
 };
 use core::{
@@ -417,7 +413,7 @@ fn from(direction: DataDirection) -> Self {
 /// ```
 pub struct CoherentBox<'a, T: KnownSize + ?Sized>(Coherent<'a, T>);
 
-impl<'a, T: AsBytes + FromBytes> CoherentBox<'a, [T]> {
+impl<'a, T: IntoBytes + FromBytes> CoherentBox<'a, [T]> {
     /// [`CoherentBox`] variant of [`Coherent::zeroed_slice_with_attrs`].
     #[inline]
     pub fn zeroed_slice_with_attrs(
@@ -454,7 +450,7 @@ pub fn init_at<E>(&mut self, i: usize, init: impl Init<T, E>) -> Result
 
         // SAFETY:
         // - `ptr` is valid, properly aligned, and within this allocation.
-        // - `T: AsBytes + FromBytes` guarantees all bit patterns are valid, so partial writes on
+        // - `T: IntoBytes + FromBytes` guarantees all bit patterns are valid, so partial writes on
         //   error cannot leave the element in an invalid state.
         // - The DMA address has not been exposed yet, so there is no concurrent device access.
         unsafe { pin_init::raw_try_init(ptr, init)? };
@@ -523,7 +519,7 @@ pub fn from_slice(
     }
 }
 
-impl<'a, T: AsBytes + FromBytes> CoherentBox<'a, T> {
+impl<'a, T: IntoBytes + FromBytes> CoherentBox<'a, T> {
     /// Same as [`CoherentBox::zeroed_slice_with_attrs`], but for a single element.
     #[inline]
     pub fn zeroed_with_attrs(
@@ -554,7 +550,7 @@ fn deref(&self) -> &Self::Target {
     }
 }
 
-impl<T: AsBytes + FromBytes + KnownSize + ?Sized> DerefMut for CoherentBox<'_, T> {
+impl<T: IntoBytes + FromBytes + KnownSize + ?Sized> DerefMut for CoherentBox<'_, T> {
     #[inline]
     fn deref_mut(&mut self) -> &mut Self::Target {
         // SAFETY:
@@ -565,7 +561,9 @@ fn deref_mut(&mut self) -> &mut Self::Target {
     }
 }
 
-impl<'a, T: AsBytes + FromBytes + KnownSize + ?Sized> From<CoherentBox<'a, T>> for Coherent<'a, T> {
+impl<'a, T: IntoBytes + FromBytes + KnownSize + ?Sized> From<CoherentBox<'a, T>>
+    for Coherent<'a, T>
+{
     #[inline]
     fn from(value: CoherentBox<'a, T>) -> Self {
         value.0
@@ -657,7 +655,7 @@ pub unsafe fn as_mut(&self) -> &mut T {
     }
 }
 
-impl<'a, T: AsBytes + FromBytes> Coherent<'a, T> {
+impl<'a, T: IntoBytes + FromBytes> Coherent<'a, T> {
     /// Allocates a region of `T` of coherent memory.
     fn alloc_with_attrs(
         dev: &'a device::Device<Bound>,
@@ -747,7 +745,7 @@ pub fn init_with_attrs<E>(
         // SAFETY:
         // - `ptr` is valid, properly aligned, and points to exclusively owned memory.
         // - If `raw_try_init` fails, `self` is dropped, which safely frees the underlying
-        //   `Coherent`'s DMA memory. `T: AsBytes + FromBytes` ensures there are no complex `Drop`
+        //   `Coherent`'s DMA memory. `T: IntoBytes + FromBytes` ensures there are no complex `Drop`
         //   requirements we are bypassing.
         unsafe { pin_init::raw_try_init(ptr, init)? };
 
@@ -942,9 +940,9 @@ unsafe impl<T: KnownSize + Send + ?Sized> Send for Coherent<'_, T> {}
 // methods that access the buffer contents (`field_read`, `field_write`, `as_slice`,
 // `as_slice_mut`) are `unsafe`, and callers are responsible for ensuring no data races occur.
 // The safe methods only return metadata or raw pointers whose use requires `unsafe`.
-unsafe impl<T: KnownSize + ?Sized + AsBytes + FromBytes + Sync> Sync for Coherent<'_, T> {}
+unsafe impl<T: KnownSize + ?Sized + IntoBytes + FromBytes + Sync> Sync for Coherent<'_, T> {}
 
-impl<T: KnownSize + AsBytes + ?Sized> debugfs::BinaryWriter for Coherent<'_, T> {
+impl<T: KnownSize + IntoBytes + ?Sized> debugfs::BinaryWriter for Coherent<'_, T> {
     fn write_to_slice(
         &self,
         writer: &mut UserSliceWriter,
@@ -1210,12 +1208,12 @@ unsafe fn copy_to_io(view: Self::View<'_, [u8]>, buffer: *const u8) {
     }
 
     #[inline]
-    fn copy_read<T: zerocopy::FromBytes>(view: Self::View<'_, T>) -> T {
+    fn copy_read<T: FromBytes>(view: Self::View<'_, T>) -> T {
         SysMemBackend::copy_read(view.cpu_addr)
     }
 
     #[inline]
-    fn copy_write<T: zerocopy::IntoBytes>(view: Self::View<'_, T>, value: T) {
+    fn copy_write<T: IntoBytes>(view: Self::View<'_, T>, value: T) {
         SysMemBackend::copy_write(view.cpu_addr, value)
     }
 }
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index ab6b34a0fc97..26463ff7b53e 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -534,7 +534,7 @@ pub fn write_slice(&mut self, data: &[u8]) -> Result {
     ///     writer.write_dma(alloc, 0, 256)
     /// }
     /// ```
-    pub fn write_dma<T: KnownSize + AsBytes + ?Sized>(
+    pub fn write_dma<T: KnownSize + IntoBytes + ?Sized>(
         &mut self,
         alloc: &Coherent<'_, T>,
         offset: usize,

-- 
2.56.1

