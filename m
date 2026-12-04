Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796358598;
	b=0FTs8rbwLHxTzqR94ATvzCFbH4v+b7+dfz3u23pjIgVBdf3IU8cxQE7xzugCJLvZ8uOg
	 d1STs8bVvpu+u8ItGnVgp74sNOsBXrV5uiVmgkCmDHxWLn2CyDfaswmtGwnYmKniT7/I+
	 2ILMqjDks4wmDub38//qoi0p4SchLp7hcCC4eBButpT0sAXGzqKC8F1YkZ38c+8+zbCBB
	 Ti7poS6pDuYRWdXipVA2nBqTU3PV6sH5MzK5qwMl+CEC1QEc+BUDPh1ZLXhRnSDwQ2DwX
	 Dcdz1wmdNHQPK7Tnm5LQp+iVmdk8arbJRnvlk5Ylz3sbdwVbDEkmjDslUZfS9ecaBQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358598;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=q9PVXXManmSZrXxdjn3p7vo6rfFwiu31DySRVLUraSc=;
	b=HDVzyLe13amuiMz6nSZVxNDRCVu4CJQ2NBTfvtzLWUnCsVYKzYoMVEEpqegCNTC2QGYb
	 vTutX2sUdrCd2ftaKbzrAHjFwOb4OvrBborvrc3Q2dOzhK6RQ8bpN+gO4gFa8l39NOeqF
	 0Cg8tW2SfeKpDEXofed4eln4i/DXJ4WdtDhD1FpQo2opMa58VNYICL476f1XkEO/6I6+n
	 gxZMjSPFaV7bttjFptchVayae7zaoCICb3LRLr9u3v2DHyYSsgs+v3oCN5l0UW3DxftwP
	 gm9hyT0tCrQCtJM/m3OuryfXP+pFN7XM4Z2ETEkl6ON9qz6ZuecIupPtAzZOe47h5Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TREhUM4Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.69
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012069.outbound.protection.outlook.com [52.101.53.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEADF606A32C;
	Fri,  4 Dec 2026 04:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEADF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TREhUM4Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=idJb+LqrgIKc7AKmB0fniPhp8fT24TyYY+EoQY2KXO/YcgswMWNFXLRqlXpDctMRR3JKRC1IyggxgsPJ3SDfEVgi7sBv++whBxhRKBRCWvGSi75ZOCzlBPtZiUT6fwR19orgoP8t0eCmWpRneVpMwDzJ+Xpyjk/MlABMFi1+EzmW7DrfencF4wDU4IHw5PHbK1griqouJ46GJQG4H/8vP41IhD55MwKog8lKTBcRqeYm6bw1jpAPKIvTHh2qcEFbFBU73J+n5VVgGZI2OinRGKeQxgyeimV1Gq/1uWuLVarl7g4w1URPv+vzQ4EZ6s9lOecg/rFbdoV4Z5zLWlFiiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q9PVXXManmSZrXxdjn3p7vo6rfFwiu31DySRVLUraSc=;
 b=LA2qiBQzCoPRZf6gy+gnh6GeI404HtU5g/vixC1+KeOKsJAc4UIfy0ZPlaKiHISwd1UKWLCAdZS2Q9LpaUI33TFQ+rPzwY56CoRTrUaJA2ALJTv7kqM77A/KuD+gL6LyV+V4Adrg6QjsMDe0OZuPchHKyOiLNcIPtUAPppLFeqn6zLOVGCmPI+JhoicrtMS4UbljN+wBPn5QXOXamDrWo8gqfMjOnKMf+JdwgzVSnhBzbs9ZsJOXdn46DhJ4FvmLIAhYyz7MSxCpJeh7AgQrizrDyLzkqyuC3RMMXvXMIvke3tG3Q8FJLl4QZ7yoOUybqxWDz6fwtmVvinF8F0yHpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q9PVXXManmSZrXxdjn3p7vo6rfFwiu31DySRVLUraSc=;
 b=TREhUM4Q+FEMgA9uEVlOYmzfPCLsEwjAeR74g1e37pjZXQ6WH+hKxas0jqRl8IErcfeVb9ZzKTfzs/vfQtFfkv6Iv587LqaJRDLgRUnX2hsPljrStFbQA+NjwA7ncr1erBatL2B1kCvCdpaD/QjOLpAe/8Q/8uLsa0x9goWfXrWn3Ox7wZf3iC0UrfLzJLE3eQdFBY6ZxMTevIzYsU8++WmFkBySj9fAtGRJ647ueSfjMh2LqSzz8wOd4UT9UTz5qWmfri/dCNUb589sVhgE8fWgFpVbM85Yg+hqyuqOeO/UAZlEv+31QW2n/yftB77hIqs2th6uXs2NfdONMj1JeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:29:51 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:29:51 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:29:47 +0900
Message-Id: <DNBNZ2QZL9XD.36SOP7FCC5KAB@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 11/15] gpu: nova-core: firmware: add r000 GSP bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-11-b1463ec6dae2@nvidia.com>
In-Reply-To: <20261203-b4-r000-switch-v1-11-b1463ec6dae2@nvidia.com>
X-ClientProxiedBy: TYCP286CA0310.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b::7) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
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
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: 00e2744d-e34e-44c5-c2d4-08df51bf3cbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10070799003|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261021121427099003|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	nRo2fR39QsEgbBycoxPYaRmDYYoKzhGY6cUzTZHcJgKeC7YFNuFlNaDuKT9nj8Bl6ZYi9DcW+UfWAUBWt4DLimHgMpjITQkyk/waPw2w2LOm6t0rQ8qrEPdQSAd1frYjcuaxeQNLe1us17Cu3bqK6KXn/Vc/CSDH1UdQPV2yDzqo7ybWdW5mCECC9uQuR2Odt9x+VAf+zTU0/gM3+kcBmCUfwDXOLOt8df0kHRcrX3+zAMgoC/CJ2ZzjriIBQobMJqlhR0JszUC0+OTXz+ca4hUxCFQ+2nk4E6zuKDxVsi3P6Zq0HaWvTFTaqC3Aq3afiNiaNRQ17Ed37dEXYI+sA1Z/8/uSu9DSSDQ2zyV2rRY+DngE6iZgwwKIXoDzux/i5n8iulua/rl6jgKWeAsK7XBGvi8pDmOeRNhZ8ONgc3HIS2hTbtZ5rf74zskKLfspaHh00KBEVGURHy2rek+9pcpqA9AziTdd4i89nYy34ygdxAqOcyLQkHpZd3XDRjHcZu+Qd4yonxzjdP8YVIIRQpI8pZUUDASDLfZofoM76F/IeCv0C5aq6JlBSsXjlePS7d1ACL0xOc6TZQPo4UWe591879xzn6sRsD1u+zMzNk6RF0o+F5FdsGj37wKw8vvEycbm92g9/B9qDgF6BuZwvo2EzAIJFHegsx+UHyYMfDjZdSBalxdIUkbPrqYqKOtA/bXsUIwUTNWgXBjE87iYwQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6413.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10070799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ME1FYUNBby8xUHFBUGFMck1RbzJDYjRVQ0ViNDJsMFNlNmduaTVNQk5zM1hv?=
 =?utf-8?B?M09pcXZKSGZIREI5eHNIdG56YlRzbjBrU2dDMHM3a2VCK1BWMy9SZFFZMHpa?=
 =?utf-8?B?ZEFtS0xmRVJIcEtmcEYrR05wNS9mbnNHakN1eTQ4eE5oamFuZTlUcWxTWElO?=
 =?utf-8?B?KzNJeCs5SkYzUWV4ejVDV0hSRWdDUC92ZWU0ZFhPWnA3VW5hM2xTUW5keWE2?=
 =?utf-8?B?RWFjdll4THNaMGdlTjFMZ05tZmI2ejFLSGkrbzNhTHdVWDkrOTVYRm16bDlI?=
 =?utf-8?B?WFdxb0d5MWdUVWlmSXJ6UjBvdjhlRnlmcEw4VktIbTlXNEYwYWNrMkN5RFZN?=
 =?utf-8?B?dVdVZmw2Nm9WVmRrTVZjWVZiZDV4MUV0a0g5cVZadWhIaGhGZFp2ZGdWckUx?=
 =?utf-8?B?S2NrNWVzZjIxcVFhMzNTVUdFU2pFY0ZGQlpjTHE1L1lGWXpDMjF4UzJaZzZI?=
 =?utf-8?B?MkRUVFBoZ0VqOXFiemEvb3lYS0ZZVUhGY2wrNHV3aE5zSW82a2w0SjZIMTBJ?=
 =?utf-8?B?UHNhbEpPMnZLVHc4VHVmTFVYa0RvNGxGUTI4RGgrSlVvUzBBZlJaZC9lNlQr?=
 =?utf-8?B?ZXY3Y2FyYzlOMjV2Y2lpY2EycVNvdzBYVWtuYjViZWNjR1pOZjh4UmNyd2g4?=
 =?utf-8?B?clVMYkZWMksrVHVXdGpuVmZwSzJPVWJ3RmxmTWdNd3lNY3FNeWZQTUVUc1g5?=
 =?utf-8?B?ZmRjb1NYVjBmbUtKR1pYci93OWdGWTN0T0hCMEhFeGhxdFhhUGNlUncxSGZq?=
 =?utf-8?B?UytkSFpUVkdRbGswN1N5ZjF4N0llbEZnWit6YmJNeUI3dnVUM1NmVHE1OXVx?=
 =?utf-8?B?eHg5OU85RmpYVSthb2dRN0huSUZZY3JMaVcwYUZ5aDlJeDYza2FNdmVraC8z?=
 =?utf-8?B?QXRLYjcwQ0dqZHBSLzBUdDJlM1ZjOXA2Q1djSS90VFFESkt4R3ZpcXY5ck1h?=
 =?utf-8?B?SSt2NFQ1TWduTlptZkFadURxbDJMWWw5R3ZQazlkWGc1YTk2MlIzMWRJQS9K?=
 =?utf-8?B?Y3drZ0xqd2Y5YnNmMWYzd2dGOElXNjFQamx3UGIwS1VZdTJNdW1rZDVmWEpp?=
 =?utf-8?B?TWVMeCtOcUw2Z1VQQ2hyRE9xWk9SUGk5dGY2T3lLVW01SU5FOFJnR1l0WGw2?=
 =?utf-8?B?S0ZzbFhYMnlRenFGM29CWjBja1FtdEFJR2RnemJwYUdBMm9RSUMvV0xyaXBh?=
 =?utf-8?B?T0VLS28rRW9Tait4Mi9JUVVVZ3A2UzRvRHErUGxCeUJJL25SUUJoTUZ4OUhu?=
 =?utf-8?B?bU5mZjZRK3FnV2dqQnZoNW9GSHRibnQySU02dDJTSnVLMHg3YUU2Y3QxaU5n?=
 =?utf-8?B?QTlrc3NrU0N3RVpCc3FnVmNrRU5TTWtFV3Q1ZXZmdUV1eElVbmo2eWlrWlVB?=
 =?utf-8?B?aXU1Y2h4K0VMaTZVMTMzaHFaWDVPMXp5NjRVeFJRVEgzOE9RUllCdHd1T3Va?=
 =?utf-8?B?cEt1dnl2dFkrUFJHWGpGVHhsdzZLZjVxZFZ0N1NieUVFcEVjV21SNXJMR0Fw?=
 =?utf-8?B?VHV1OEtXZ1ptWTFTQ1h1aE43MzFwZDVnL3hDenJjTDduOEM5WUJVU1FXZzhr?=
 =?utf-8?B?TEJmSGdlQlMvaHN2eUxKMXJHQ2srNDI1NTh2RnNIZUxyaWdRVmRWbDl3WHdv?=
 =?utf-8?B?OXlKL2pYcktoUjROWHZrYmpDdHR3b04zU0x5czRGa2NCcHJ4R1BXOFlueHUw?=
 =?utf-8?B?Y2pPSDZyMzhjeTdFZTgvWDhOS1dCYUt2Y0N0SVdDTkE4ZUcyUE4vZUVsQWs5?=
 =?utf-8?B?cTdiUDRkdld5ZkxjS2YrRVpQVVVzYWVhalFJM2lubFR2ei9sa05uZENBWENj?=
 =?utf-8?B?ZEdxeEFGL0ZzY1k4WFlZcUZJVEc1cDRKSGRwQ3EySGg2VDA5TklFd3ZRK1ln?=
 =?utf-8?B?R0Ixak9yYlJ5L3p6MUlPNFBQYStkNzFTTUpxUzl1UDdsWEhnc09RK2NWc1hI?=
 =?utf-8?B?eWNhVW5aTkFBNmtjVVBwdm9oc01nWjZaRUlsVjdMVm9FN0ZZczBKU2g2eVhY?=
 =?utf-8?B?c3VDS3ZyQlhLKzh5V0FpdVhzUys0b3ZYZ1FnMDBEZHpacWE4YTNJYTdzNDYy?=
 =?utf-8?B?NDEvby8yTEFSTFVQYTkxNWRjTkZyV1ZjM0FPK1F1MU9uNzRGNkFwRm9nUlE5?=
 =?utf-8?B?MHU5SEJHdkkrdytBdHFHQVVCZXlkbnJIaCsrakZtdnpUUG80ZFBVUjhHUUZa?=
 =?utf-8?B?UjhHSko3WDBwNG9SVnQxc09rdDNKeG5rd3d4MUZwTll4dUVmME9ZejRvdFdl?=
 =?utf-8?B?K05EN0pBWU16ZHZ4NklDYkl4Zk5xTHp5ZXpXUXZNeUJCMVA5OGxVb3dEakpp?=
 =?utf-8?B?WUxjbGNwa1JEV09PekVjV3J1NnJIMVgrbDNDT0xBRTAvZzdaQkJOU1BMUnd5?=
 =?utf-8?Q?1i7LQ5jWWyOfdr91sSQuScfpSKHxrfWRjBPu9Xk8oCIsF?=
X-MS-Exchange-AntiSpam-MessageData-1: 9etlkD+PBbgS4g==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00e2744d-e34e-44c5-c2d4-08df51bf3cbc
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:29:51.1653
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TdaGd1QyaXQ3gXDsAqQRUe/03B3QpN1aFtU9XaJJqiyby1FnmNjWJmOJhcKFGk3EBhp9BDNBCcwRJt7PBrWZig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062

On Thu Dec 3, 2026 at 9:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Add the generated r000 GSP firmware bindings required to switch the
> driver from r570 to r000: heap parameters, RPC header and function/event
> codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
> startup arguments and FMC boot parameters.
>
> Nothing uses these definitions until the switch to r000.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---

Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>

