Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948980;
	b=EPfVmM3BlmxjgygeP9oFdO1YdCaIyf85mqiWo+jNna9/+Jq4NH1IiUi08ChtZ4V96lnv
	 h41btCagMAw4vWpdcMZDF8m96daMlRAdQEPeYlheP9kn1wZIhaIhUHTkzyTGI6nJQkEv8
	 7j9G9E2tyGi4nKl9ZXgl8hG0Qqe+SWvYJmaqfEioHyxpqoS9A4OWz1WxTAoc/w5nZfkRM
	 jAIBuRaOg10fFjSxjK2KpDXlefcqlE+mTABSz3lT9WYgcyOxB6DPuBwVbXFnceZxPN/JX
	 zUmMPtSBZL4x9g5u51WYZCBU20Xs6aXrNrCUENxuM1I/TWH8wieaD3WNCgwgpazPL/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948980;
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
	bh=Zva/T//FatGp2qzbOUVZa2V4PBPI6v5rbU3JVI6gd00=;
	b=Zg2iyHGMCnG6e7HMrY32/gV++TM51Nnz9AsyZ1QgUwyWVDCPMPtVz4LetQ612fRP8BlV
	 gkwy+7Jp+t9EYUH8pe2b6g/jUffuWqw10AuSLrvFKyypRxC3JCiDASPv8ora6aeEWLNe7
	 pLgic1xVbe3Dms2uqy9xt3MU0qdcj8BgRtAAPGtgogaHYrbcwES22FmwvO0IcvU0nbkhX
	 yvlViHo1CmfhzoFoTd9BoQ4ms8ieqsr9LGK4bTom//57Nv7dRrpLo0l96BJjZJnzMma0B
	 LLcLeqhGv//zpWdtqYtu42HVT/GDFP1odUF14icCHK5/+I6e4UHg9rqiW/QedKGJDYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=nWP2tL+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.127
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021127.outbound.protection.outlook.com [52.101.95.127])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD573606A337;
	Tue, 22 Dec 2026 14:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD573606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=nWP2tL+G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jHxzDTa1hUc+OZMIkql5E0kELR4+Noq9aZoEibuQIUGQ2PGzMHxXDcU7lJNIMo/BBu9JbxnXVS3XmgzsC/UlZRmyN3ykSqECMv0Xpan69/2D8oHBD5zlngxq2N0K8x7mVS23aAKGTYEgV/s4+eNXr1V/7Yb8nIuwo57yEM6mmZWGFlrMDyK5pPM7H6mmf9vlOx/gVz6j/tIzNWiRXDYZaC/BO4Fln3yrPg4qYj+n77xjpkO0orUC1B6UEQxvo+fgUvwWs8Fkjhm2oO/TF1903uyNbyuJNTgh5MMiXAUqqMDRZA6Vtc/Sq/VXbrrGUH5DLK1yBZj2dSY0jc61KsDhiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zva/T//FatGp2qzbOUVZa2V4PBPI6v5rbU3JVI6gd00=;
 b=CmN03ixiPH8ug5bS6FjAq1Ne5CK622fkp6mEeIgz441QIJuDtTyb0dmIF5aVLLKHeWzGAiCtr2UnQBi5KF/Svu3H3o3Q36Iuq1LylG4XUsOQ76uWHXi7j+CIn0hx1b6U3CxIAE/4im1RKwVMeTs+SJ77D3lzJn9ejGJnImMg8HoD0cFPSlnt3x4j7C5T7FHymvzqJ7vivXMgzl0SKyOBqScPxPM4F8sJ0vBDcFUQbW/RN4PydRqmLGnsMJusz2kCu1XXGhViSmIIWodOWrLz+5+9CKe+feHQV5d95wNaO82sJGkR0ga68A58FFNiEyNAYa4tFgwT3raKacU86uXuow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zva/T//FatGp2qzbOUVZa2V4PBPI6v5rbU3JVI6gd00=;
 b=nWP2tL+Gh36QYIpAs0o5SL/t1HVPjhCIRQ2o33sMMdGcJqI8tUpGRFt2/2DeEiiga96n3mM84b1wEqIIsNsdk9u54R0CRlOFF/cwA5LoBXJLyfC9XbrTPV0pztD3MOurcYTrvzyJLjoF8Gbguveh1WiMWiqGITOwdOcxdS3vbK4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB7964.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:212::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:16:14 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 14:16:14 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 14:16:13 +0000
Message-Id: <DNRBPVN5RORY.3R2KXWAZKQY2B@garyguo.net>
From: "Gary Guo" <gary@garyguo.net>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Gary Guo" <gary@garyguo.net>
Cc: "Miguel Ojeda" <ojeda@kernel.org>, <a.hindborg@kernel.org>,
 <abdiel.janulgue@gmail.com>, <airlied@gmail.com>, <aliceryhl@google.com>,
 <apopple@nvidia.com>, <bjorn3_gh@protonmail.com>, <boqun@kernel.org>,
 <dakr@kernel.org>, <daniel.almeida@collabora.com>,
 <driver-core@lists.linux.dev>, <ecourtney@nvidia.com>,
 <jhubbard@nvidia.com>, <linux-kernel@vger.kernel.org>, <lossin@kernel.org>,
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
 <DNRAGQ51MB8G.4A3PG926LPXA@garyguo.net>
 <DNRAW1FPG8RW.1SYLBU3XEJI7Z@nvidia.com>
In-Reply-To: <DNRAW1FPG8RW.1SYLBU3XEJI7Z@nvidia.com>
X-ClientProxiedBy: LO6P265CA0011.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:339::17) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB7964:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f28ee16-4649-4ca5-e68d-08df60362303
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|10070799003|366016|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261026121527099003|6133799003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	dSDwYgHYvtl136UgEuz6OysGrf1ixS7Xwb4WtNr8Ty+snEFdrRpogTfnGCRrgS96iniOX6aCMm/QZdVqXnJbvcRqy2A61D2FTsTlh7kAnhipbMzGA93jQO3MrnCZ0da5OprwHuaP52QdFi/ODEyVE9lBF+CiPRKTPRa2mFLIgkAvpytT/7VGMv6j23chaNujHUJl6T7Qh3HWa3tT8YqgV8cNki8Q1/Y632zf82PTuFCP4nmWGMnaC3fQmJV3HU2MIJ5ncew85U2oMqAFoOePXCorIPdABNZyqSRmmZ70WM83rpgsNvvnIi9odrkh4CkVM2SVE5m/dw+tDc7vvexT40IPLWy+rMKdfBOdp8fc2bFwxVWQ9PI7n8mdsxQvFg7wro3wD599eeYkyLbe65vQoRPFMcn6WZGxBUIQAJYAR9IT/uOYz78p32v+562kKGCmDkqEqzON3eE/GGClQ0E1iar75DIcJHkunpLNn6bdNL3afHtINhCoHRUYUSLwI5Ki37Lj8/WaZJaU0TW65yDUlojvq4GiA5V4DAE2re+nNdd9K2QDxIqFRZYlxANLhh5CiooeFwZAC8M+Oo3ABgY+acx63Z0ZfJ9I9pRGob5HCJ09vGBkXrBjpesRiM5xGWiM9Sk12uf4gs5ThuIQKZ0Nul/qDC1tRFzDCJmHxDTaJcM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(10070799003)(366016)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026121527099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YjloL09RMExaTFdJRFJTNXJ6alV6bHVqVE9tQTVzYmtaY2FnS3psdytHWGlK?=
 =?utf-8?B?dTlrUldaeVErWFBFZFlqL2dCTEt4YXBYMUsrbHNiMlRqUjZoN3FOTHlkbWU0?=
 =?utf-8?B?SnVnd0RmZk5lbDdGSW5rRkx3ejIwUzZpdVQ2NlFMVDAzY2FmR01rS01hMXhS?=
 =?utf-8?B?OEVwL2ZIazQ2dnNmU0IwdkNnNVpVdHRWb203TUZNTHRvV3cvK1lldTM1clFE?=
 =?utf-8?B?ZUpSUGNwdjJHZDlsME13Qzl6dE5uSlBUTHlQOXgwSFNocC9jaGdJTjZuSUpO?=
 =?utf-8?B?eGpjOC9rQXNUV3phUU9mdC8wa1dlSlNNYVd0N2cvcENvL1RKQUswOVFneFh4?=
 =?utf-8?B?bWpSOW1DejE3ekVwKzRJU0k0eVZoSFgyWThFUENuMjN1RDFMNzdtTzQ4Nmdj?=
 =?utf-8?B?UmxOempZaEpvaDlXQW9mOHVXb0NhbE1xYTl0SXZRNng5Slhud2xlbUFidzhE?=
 =?utf-8?B?cEJZKys0eisrVjdhMEdMQzI3aXF1bnJrVGhLcFlNMTNncHFHUHp0cHhiZmZW?=
 =?utf-8?B?S1BsazQzZVdDUm9yVlBsKzRYZlBUakU3d3FuRm1wMTFlZTdSM3VobjduQnFE?=
 =?utf-8?B?OFlmb3MrbHlPRmh2bTFXOUFCSG5Ea3oxcTJOUjAvOU5INTlTZTdtcUhJUlRD?=
 =?utf-8?B?bkZVRTE1Y3JYcGxvVDl1ZHpqdkVqeE1MYXd2NzArZ0U4NEhXMExhdnhjV1dW?=
 =?utf-8?B?T3ZibEYzcGp4MXFtVklxTHFvYVdUYXJoZ1I0WEhuZXI5YmprY2dSUitJTDR2?=
 =?utf-8?B?WktVVnN2TUJWMzFKTnhMWlBEL0J4NlJ0cUxhYjg5OEh3c0pCZ2FJVk94bW5E?=
 =?utf-8?B?TWJSSEV0cEVsKzRuaTdaaUZvY3h0Q1YyMnE1Z2N0amV1L0FmRkgyRS8zWStS?=
 =?utf-8?B?SjJTakR4MTVLMEZZN1VyejhFSjdDbWRhNlRoa2QwcmJRbUh5bTIwUDRTMlFZ?=
 =?utf-8?B?cGh5eUNPM3RERnpFemc4Z21iNVVBbDRiYTlsWEcrb3RXZXRIQkdZdEw3aGFN?=
 =?utf-8?B?ei95ZXVxa3BSdnFxa1VkWE9YUnJGYUw2Uis3TUR3T0FCM1Q4dlJhbERva2ZX?=
 =?utf-8?B?Qzc2NWRXMWFFRFFKZVkrU2NOWG5HL3F5OTRiTkVlblZoMnlaWlBnTnVlVTM1?=
 =?utf-8?B?WGdQQ3BnQ0VsSGVweGNjRUNWWlFVTkZ2MmM5dmJiN3FteEpPNjZsOHlLS0Zp?=
 =?utf-8?B?cExQcGFUUlduZ3pwdkMrbjE4OWYwWm81OEdiNlVmNHJXd3puTDdlZ2p1YkU0?=
 =?utf-8?B?eHovbjZkdTdaMXJQY0RYN3BLcjhaeTROcXphUGRnUlhFQzRzZXlUMk9aR3d1?=
 =?utf-8?B?WjlCczlGM3ovS2ZzRFpZdUN4dWJ3MmE3SytyZXY0TVY5dmpQY2JpVTRmM2du?=
 =?utf-8?B?Y3FTTXNrM0FnV2paWTJ3WVNGWklQZk9UdVRUcU5KRXNGMXRwOGcyWllkblha?=
 =?utf-8?B?RXVZSVNoQzk4K3pCb3lIL2hLOVN2V2NINzFqa0RoWjA2Z0xhK3orTHlQamlm?=
 =?utf-8?B?dC9qbUFmRHNuV1VydXZVWUVTaFJESURVQ2x1eUJwSE5ONUJVVENmVFUwd29w?=
 =?utf-8?B?NU9mTnNzVkVWTjh2Qy8yV2d5YjhaZWo2WElJQnkxQVc5aXJkdlMxS3d5eEwv?=
 =?utf-8?B?cWJEU1gzOFRoOFlVdXVCbXlqaC8vd2ZnelA3bWhGUW1QeG5iVEdLd0syd3hH?=
 =?utf-8?B?ZStRRFROaEd4NDlzNnFYTm9LR0lIZTFJVkhpdzZXQm1pZDRIdUJ3SzlDWk9V?=
 =?utf-8?B?NjJZSVN4ZjMvdXVaS3ExY2VFbE51aGt6L2JjU0ZndHJveUptaDJzQnNYUDh5?=
 =?utf-8?B?YTY5QkoxWjQ1ckJFOGJuMXd4dmxtL2hQSHUxc1dGa3ozRkp5TGdoM3BDWnlr?=
 =?utf-8?B?MFVFdnJvMEpITEw2dGE5UGwya0VmWXlhRjNpRlVBSCtIbHBienRLT2tEaGpI?=
 =?utf-8?B?V3R0MXdhOWZ5WFdQaDVJSjg4UW41c0pkMU84TlV4K3NMaUtLM0dQaG4zN2VK?=
 =?utf-8?B?SER4Y2krR0Q4eEdlU3JseXlhV0NZM2hrQlZXdHBMcFQrZG0xSnNzR2dHSURI?=
 =?utf-8?B?OC9tcjg5UXh0WkJvVm5vWXllUXFidE15TTE1VXg2eC9QUk5pN0FnZ3Eyb3Vy?=
 =?utf-8?B?VTZmaXk0REUxd2lodTlMcTJQWFIvQThzRlVLNVZYdU16Vmk1eGpvcjJpL21V?=
 =?utf-8?B?R0thU2cxeXNtL2ZiZlI5YUpCWjFNVzlUdnZYRmZLc0loNUFLcHcvWmtQRmNh?=
 =?utf-8?B?V3Bhelk3NW1IeVh1ZUU5MVhQenFsMnBJd0Q0YXUvT1JqdHdZZUhqZ0hwUDh1?=
 =?utf-8?B?UjFrWU93aVBHSmJTdEw4YjFuMzZmTE1IaWtTQ1ptdE14NnhSd0F4dz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f28ee16-4649-4ca5-e68d-08df60362303
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:16:14.4671
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NBzWGpUxia4+qb52jEfxfbnju2cQxYSpwSCEtESp/WAgngk4bOyecwFfKPf+e7WJ907CpqsZI7eFH6XvJaCBWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB7964

On Tue Dec 22, 2026 at 1:37 PM GMT, Alexandre Courbot wrote:
> On Tue Dec 22, 2026 at 10:17 PM JST, Gary Guo wrote:
>>
>> I'm hesistant against global enablement. It's quite possible that the AP=
I
>> surface will change (perhaps by requiring a `#[zerocopy(unsafe(IntoBytes=
))]` or
>> something in the future as a way to promise that the safety invariant of=
 the
>> type to the library, so we should at least have an easy way of auditing =
which
>> code depends on this feature.
>
> Is a nova-core only enablement ok with you for now? I'd like to move to
> zerocopy before we merge the vGPU code, and the next features will also
> feature new messages that will need to use either it or the legacy
> transmute module.

I think targeted enablement is fine, I do think it's better to have the mac=
ro
checking for implicit padding than just unsafely asserting via manual
implementation.

It's ultimately Miguel's call, though.

Best,
Gary
