Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823819;
	b=sE0pfoJcS3QBViSxJYcKLjUZVmXfWi6SfbfpVRFH2fgYSC1puGYCvZjXCHxSY8wIqwEq
	 5zJlFRaEKBppPGg6YRaTjJSljRdJvITMA7WLGzIKPvI8B40MUajrqi+CP0zUFRVv0Nim7
	 AR3L6pf8w/xHLzdBD0rNEh+YXSEk4py9Q5L9ozCxSVnBpXLnHW8vUp0Xql4OSE2h0G5EA
	 z9l0Bg8aJK+O8uWUk7ZBKGoi38XB7IJjYKmTYNFeHxFXoRV4TpTclIs59LIcqNg4MMB/i
	 Iqdi31YFI/LnYXQjptjA0xYh2aZ2OVw6O8qraUO4X7B5YrivB7KF5TTrs0Vp6eFygZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823819;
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
	bh=Vp+Td2bPVyeklvU2NjPHyWPYkx2UR1SkTox4XBWXU+Q=;
	b=DQM455Dui3+z6/8XI3wNb4I+Dl7vLp0gtnz2NIe4IVz/ebVvMVrmdH+2UbM0OGrCKcwM
	 HJbqDdvbHKVOHvo6AGo46IrA0jDjG/V8yaIx6VINHXOOjjavznys18XumBnM4DDUBwJNi
	 7EmnWBVuLKXq52inu9gvoRYhtS7MwJnP4m/1AsUyRMqizxJJ1rtcBXYN3xXpbzYgiNZKD
	 Pkvz0nX+aBZh/pxURmZ5vUvrYdQHpddcLyMJZbm2hz3HB1gFu7DoT1DZJrt2j/m1Lnd98
	 3ihcTQHC3tvxUvIZNIAbdzA1v/4yTvSvX6lWP0bIG/WYwxdFLYMi6DyOyd/k7o2WLUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h5izirJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.6
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013006.outbound.protection.outlook.com [40.93.201.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE44606A335;
	Mon, 21 Dec 2026 03:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE44606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=h5izirJf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ORIRUvWxFhn40niA2WON+ZfOq6Q5C67Egjt2amZJCwWwQpWz8VNx9pHviyx+ZmBjbX0s/PpkwtzV4BWB8iwaxzwg9jbSbZ9HpRCJQnTjCUeeG/Bz9c3jh0CaM3GXdcykrrxRJk622mo7GPkiz+jNJHRI7XbiKwKzkEtT+PCkmUBH2jQzPWiWWI3gFJhYFLFj3VGsKugLhfsxnkGI0N1Ua22MoYva7Qzn57v+ZdSLEU2wOs/r7BWeFyw50ikm0l9sYOXwGxy4fo8m25AX6u+3UkA0jJvhs/Wo780A/qyUo12Uk43Ms5ffghg4OCIeXOvLQAUmsfF1WAaS0XhTdLfJhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vp+Td2bPVyeklvU2NjPHyWPYkx2UR1SkTox4XBWXU+Q=;
 b=q0VhUSGHnTHAKnuO9q1pmGgDnVcwDXR21iOqS+DoM7nTt2lM21kkkO7syBpUv0kksIN5ea2koqnAj/xYh626ZfsO9qKgNTVyi+QvRX9ahVWiE/zbPNC767CTxExhvlW6jZ9/UAgCi4+7nMvK5rGLmpD+2XS6LaS5qFahVq65A0nMVEH8Q8MvYDNa5xDzLB0E4qmCIL05fOfbRSeYpVe/220OVThW1z8X6vOZeDFgd7EaTNdWR8bVLBirUtkcr6lDYCxIJ9jyppKl33F3jBPNc1N7OCADdYRPDkrPilnAAuLrLW1pPuQbwo9EvkdNBnefYngpvPGN3pAmwoUkEHQMIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vp+Td2bPVyeklvU2NjPHyWPYkx2UR1SkTox4XBWXU+Q=;
 b=h5izirJfbLo3utPf2e753qmPT1XBMw1K/4VzZ511IIKPMzGV1+Yje9ZbWm8hwqyHd2dksSs57rAh7KfMyT2sN16zWVnCwLQ1U1FIKNlEn5jk1IlqXqWMy1I7QJOuxmM0V32fm0wsiKgSloGGTfE7HqdA7uj4HSCvJRO7pwlrd6syeMC4BplaBbSwYmM8nEYKPjhIUt4f5/gNv9mVIIyDFfQR6ewWMkMslTIucyqwgW53uPmyqDXJ2Yw/l3ONxb8d7leEt/bgwm8o5TJS4OSxPJ9d9kxJmMmYl1mQ01KhpvMmM4fZWssgqIUWq89KaF1Q+//0cuRxHcCZdcFl+YL1Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:15 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:15 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:05 +0900
Subject: [PATCH 1/8] gpu: nova-core: minor bindings update
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-1-9d65b236783c@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0180.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c6::13) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ce1f027f-2260-4116-9562-08df5f12ba1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|18002099003|22082099003|921020|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Yft9sktJHqcZkSHb5aGderVB9adG4OUKgGSlLcoCzwvVZjwn22qFa3UySQSkUClKm8vnE3KTZGPVCwLDXsaaTWKbvnsDiRVgG+pJeBWeItOY6Hzl03IfYd82lwkcS8X0pqOs9z30fy6A4TR+92rj+ddWUXjzgMlPd3I7/MyJjmwJyd70eE3WmqHzykWtBwOq7NYa8HVF/KO+pqyjvLUWXxWJDViAWRp29HyInjQkpgLSl29ku8QwD7KumjqUY4kFhIDGu4SvX8JDQDqSjAXbXfwIVvXNelJgOj2NZxzEEfk0GXdjGDhlOip4ZCrt+QXVksGVRN8Xk43/KxVoU13r+yao5LjrgB2bcU4nshWZx33qUi++BOgfOAtZKAljEL0oQzsYuOacK3LycdikrrGLBPhaXFutF/U7ls4KTLshWEqPHcOKu0cOuX+mQ8MLdDnoeMn45Dw5hy9yr7pioJPFdgnzgyapzOvVymxIag1o+ipMq5LlsvqRgqFlEKChoXZaiPnvUF/2fksLQCVD5pT94PXA97yMJYTU2H3uP6AofgxT2545kW9G2HskyBpisjGsUn9GnSxpvFYbYjGHKHfJmLCfztaVnx7+/reb8g9Yek2dEjElS6oGex9DY9gA6qP8i7YddlNM1DMu6uJGl1Wv9S0T1ogMinXkUfSqzgg7NBHWmNiGqNwhKDjIRdJomFiTq1q0A7CNk7Q+tIVs6gZwCw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(921020)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWtDWkVtRGRSQ0JkZUtDMSs1TjI0UzFaNytneVBwd28vWUhKZFZRSlJ6RFZU?=
 =?utf-8?B?UWUyTEVyODh4REIxWGxSb0FmVDNCd2pSaGRNVWJZR1g4bVh0T2U4SEZOYWtr?=
 =?utf-8?B?Q1FFV21OUHdtNmFCUmJ3SVI5MjI0TWVuZzRrRnFSVnoxdDdMa3RNQ0pNUkJ0?=
 =?utf-8?B?Rnl4dUpiMW11ZndRVDE2eHY0TlI1bmZaazl6MGl6Rm5xZVBpR2JuVEkyaXhp?=
 =?utf-8?B?bXJYazdtUzFzR2NPTExXbGpmQWJsOTlBQjNuTElIWjQydUc5aFphbE9Icjl1?=
 =?utf-8?B?dkdOcXRTdWd1V0tOeU13dmRJYUpUbGh5ZXhYWGUzS2plWkJ2UlhaaXNob1N5?=
 =?utf-8?B?V3p0a3NUNjIxL0lCSUZ1Y29jQzJwTzAwWUN5amVpSFhZY2RlSEJXYWlGRVVF?=
 =?utf-8?B?bGdJdkI0dVpDc3dLRlpMTGlLUjhZYTFHd1BTSE5mQXpIMDUwRzRKZmhUcEx2?=
 =?utf-8?B?dVdlQ1o5RDhZZVI4dU11SVN5OVdHbjZFTmxobTJ0ekhRcnI2ckk2MGl0SlVN?=
 =?utf-8?B?cWRNOS9lc3IzckpNc0VhZFpZVTVBTkpOc0pFTjdHOXdDK09HS2tCY2F2MGRu?=
 =?utf-8?B?dmlacGJkRjR5MXZoWEZ5VC9LYVNNVWp4dHdkcTN6bnZ5NUs4S3hBWmdsd2Fo?=
 =?utf-8?B?NFRwR3V2K052TjdVNFhNaEpJVWpibkk5ck1JYVdOSkg1K1FESDM2eCtYYmZT?=
 =?utf-8?B?QjVzU1ZiOEV3QmpFWnBVNjlMQ0tkbUpLSWJIWUNITHgxMHovamRPaFJock9D?=
 =?utf-8?B?dVV6cDczbG0wWHFEWkVwa3pORmxlcG44MDhBVDMvdDUvaVRxSE5XWmcrMGx4?=
 =?utf-8?B?SStzODNKSGpGdXlHRlBIQnhHeWsvZ2R3ZFBtbEJLM2lOMHUzTEJnb0ZqTE8z?=
 =?utf-8?B?M2tnN2RvUFg1a1NZMVZCUDRKSDRvL0NjSUo5TUlTU0RKSTdoVENxOE53c1p1?=
 =?utf-8?B?Vk9HUGlrdkZuZWk4VHc5eXNQTzJieUxoUVNyMm84cGNpS1o5TXBDYWFpU1Jm?=
 =?utf-8?B?b3RnQmt2V0FKZGJ5bHdDbGdQRUhkOGhKOXVZbGQvV0ViTlNOdmdRYUZrY3My?=
 =?utf-8?B?dlNHNkZXNHFaZ1lqVE9yTmp3RDF6elZXYXNxY2JTRHYzb092QXZPenZRVWE4?=
 =?utf-8?B?M1NiNDVWTXVrWUxQUnZ6YllFaDI0T0kvOUNTOXhubEpxOGk1M3ovSTdOWXV5?=
 =?utf-8?B?QnQvamQvQ0lLanZUZW5mdnUzMnVvT0J3ZEpSNmZaRGd6Y3pUOXBYbUtPc1k1?=
 =?utf-8?B?c2FBcVFvMFdJcFF2dDFBUGVoREtCQnhzaTIyL3BsZ2RYOHN4K29qNDVzanIv?=
 =?utf-8?B?b24zNlBsdjdSQWVLZDhDdXY0cG5jc3FkRlI4ekdUakg2L3dWUEpnN3A4NlBi?=
 =?utf-8?B?dG1Ud3lzcFdodkhMdTRpdUl1b2JSV1FOZUZSNGkrOEF3ZmdGcUZaQ2lRb2Rq?=
 =?utf-8?B?TnJxdjkzeUFzQmpIRCt2ekRaTzBJazVUZmZvSURPN3ZDMTdYeDllVnFkUVgr?=
 =?utf-8?B?ZUpYVkxqMTEzeE1KZ2hBMHpjKzQ1S1hjR29jL0FEVkxNaUc3NW9zMnhpMWxE?=
 =?utf-8?B?TDF4MlgvVHJybEZHS2VmMzVHelE0Qi9rcUU1V2VNcTc0cGY5RXZkeDErRTVl?=
 =?utf-8?B?Tmp3di9SVktvV0VLd3FGOHlDTWxhN1MwK0NPTXgxWDJuVGhWM0FvRVRwdmdX?=
 =?utf-8?B?dmlFOHAwblFRS2NPb0JlUzlDbDBNUzZiNW16RTRmVUF6Zk9VV3FDamY2RXR5?=
 =?utf-8?B?L3dxRFFJS00xTktMNVgxM1dockVpWkhiUnErU2hFOHV0UjUxdDgrVWNuQ1dP?=
 =?utf-8?B?UkNycFBReU5GLzFJcGRyRWxESW9BMmxrd2toR3d1eVZHQXBvSytkbXdxakly?=
 =?utf-8?B?c0RocUxXWWtCYzBRRVNtbm9XQWE4NUloWWVGd0pPZEg5WnUrSWZTdzE1REs5?=
 =?utf-8?B?L25HcnJFOWdZd2R1Qmpxelo2RExCMjg1ZDdEK2FoZkR3ZSszUXZiOTNmc1ph?=
 =?utf-8?B?RlB3RmU5eUlLZmtuZnd2STFGeFlrNmNPUTY0eDBER2gzZkRxY2trTENmSTFR?=
 =?utf-8?B?Zmh1Y25NbFdWSGFHSEtwdklmV0JVWTN6ci80RlZqY1pBaWJZQ1Q2bE0wS2FD?=
 =?utf-8?B?aDBkQjBId2paN1ZqdmNJMGIyZUdrMlJoMUZXWWlUanRBUjZlRkZyRlpIaDFX?=
 =?utf-8?B?M2phUy90TUpYSDZlb2M0ZkY0L0ZGSXBRYlNscWNGRzhQN2RoVGlmdTRMb2RI?=
 =?utf-8?B?ZEVBMnBkclQrRXhvbjRoWlhKYjZJZENmSmNkeEEzNzM1REtXdzVnUmo4L0p4?=
 =?utf-8?B?Unk2WUpjbmxqdXlJVFk4Q2R0SWJlQVVCNjluK3R5dmRndDBsZTlkV0JXKzFZ?=
 =?utf-8?Q?zrxg+ltMdPtrPov7lObmUoFzl4gGJupUX8NoFRyySkfOt?=
X-MS-Exchange-AntiSpam-MessageData-1: oAPAr1ncN0IPFw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce1f027f-2260-4116-9562-08df5f12ba1d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:14.9983
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9R7DdE9JpZh1FMoA18ETLKdyiHkKL52EWj31DX8HUJztVPMaqwefy9clxb3+ZeTDIiprVxeuqyUsblSNOljQ0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

Recent versions of bindgen mark a couple of functions `const`. Update
the bindings with the latest generated code.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
index 90243331ef9b..a40b9faf5ae9 100644
--- a/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
+++ b/drivers/gpu/nova-core/gsp/fw/r000_00/bindings.rs
@@ -38,12 +38,12 @@ pub const fn new() -> Self {
         __BindgenUnionField(::core::marker::PhantomData)
     }
     #[inline]
-    pub unsafe fn as_ref(&self) -> &T {
-        ::core::mem::transmute(self)
+    pub const unsafe fn as_ref(&self) -> &T {
+        unsafe { ::core::mem::transmute(self) }
     }
     #[inline]
-    pub unsafe fn as_mut(&mut self) -> &mut T {
-        ::core::mem::transmute(self)
+    pub const unsafe fn as_mut(&mut self) -> &mut T {
+        unsafe { ::core::mem::transmute(self) }
     }
 }
 impl<T> ::core::default::Default for __BindgenUnionField<T> {

-- 
2.56.1

