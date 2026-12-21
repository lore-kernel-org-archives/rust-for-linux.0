Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797823832;
	b=33fJpWbQxRABJdz6WHIBket9MHcn+7Gzr1XtlEkHyzy/aAzBT2b/6tyGkWg6I+PV1hQI
	 wtTiLbJ29WVGbiOcRYEoaRaYqTBf4jwimDfMCx9Ax4fFt+SdlwCfVJxh+eF0qGZSSDNlL
	 ySCCZ8+oPqGlmgCTn2mbFfF3A2e7RoCodB964tsqVhX1TjBa+PAxRoxPPFas6KYM9oiVq
	 XHwQ28VV//06B+eN3OCU3MSJck8rIZu5KNSCWZu3l5XBVoPZw8IqfXrdGGj5yDNju9FYs
	 hFm5dz2JG/P2AYQvbGOwHDZVbKO/znwn3VenIYGjOLNTPjfvJk5Ry8sfl8gP/dhEnxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823832;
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
	bh=fMrf+SeTopEaGA2Pt9uLU9VXqaYieDjbNfhuQPdJC4U=;
	b=ediGsWCXl+u/0ipEk1x6+0DeyfVWEincpL3x7bsOvYIVnY2dWiINofseMU3Z9xEGcq97
	 Wps7tqc7ok0MpduSSvGQzqZIdQ5ojvtsaAH12gmK8Zp+mt4aKX+m80YOFJs2A2NmMixgY
	 EOt7FFP5HKBueqSp8pujUlo/H6Fn/eZOdFc9PPV3vTOLBaX/42c9N7QMNPuI9pgIhWFzj
	 UqhK+Z6DCSYLH3nmqIAh6Wu7XlxTPsLA5nOBJaUoSBMwvn7DbhTrogPS582TZsBMFB5xV
	 Gp9L+4IqiPMsG8i0r1mcLe1EBuWarnrZw3123ariOqcIhOMXv1NvELVAUSM0jAeHP9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sY4RnzVt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.36
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011036.outbound.protection.outlook.com [52.101.57.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA49606A33B;
	Mon, 21 Dec 2026 03:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA49606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sY4RnzVt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Syw2pOXqIxmHjyS9GTCBUg9pY5vu4ffGv55drDnbvaCl7h8AweubO1AdbjUlSGK+TvMbabnTQJDTIILGuBXo1ssQHZXSY1cYkf2639kY6qz5B/2LS2eS9DKO8fg+xAzl0X7khWkdF9NQN5fTBh3hH9xrsEORYKTo+O50nv4iirhAlmrLSU7hUY6L9HkZC+u0nCKBKcRefnexU+brActhsqpWZPG2wynrK8XKZYZnichExPqP6oXCXsRaMh/P/0ohzPLwhwjsgR893b7Q35g0FZYgEQJ2aS+ObEygCBtr8N3o/AiJ3iMv7dN7grAPtVRJKsJYpp32BvuhvQatgvOZ+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fMrf+SeTopEaGA2Pt9uLU9VXqaYieDjbNfhuQPdJC4U=;
 b=C6JfbekcnBodA0/jddCYyzCRHanlu/WBNkfAeLi585vq+UxVK3BW14ge3jLd32PXuC08u1mzhWQcCPpsS+Y7b60fDVzGk8fjj6mCfBHMo7wniijB0SmwWAqgKqC851ATo4E0hk8RTyMd+qLgGV5usRWZMknbDpBzWMhZZDYEv6KTDGz9UcaKSRwrG07G9BFVI9SKAFVRLOIFlQdMA/pLLQQ4KaNQFfumJdr+QOCkuQfzXwdXUMx9PKvfwFQKmRPIjWRfD3y8+dLwGcnMxv+D4Dz+OoMl/8RfH8wcd32YVjJlTDQ4bFCxq8axAGPqMc5G+D2mQi0So2ImVnOp0bP+ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fMrf+SeTopEaGA2Pt9uLU9VXqaYieDjbNfhuQPdJC4U=;
 b=sY4RnzVtBb0Daz8/flK4KSmjH7cbTjP7bmENJFDsQlyoYqbGPE6t+q3y5Xf05FK2l+E+8i6lpmjuSES2WyYI8qiyw2iDGM/MURqJ/bH8qAJo9Gp0ehaRACuQge5w99o9YFqPyKyK6s1cZ7/Tf8l1y2Zqlaf+HYQ2JV4IiA21lx7htSblWQhDuSNxqMN5GwUteZ+BwtaDuczyggoalc6lR5wzL0pQpxq0812/InISPWJuqEZ0m2fYJ7iMUXPVYL5cXNoArbrEcuoR1ZyhSWrz0TKBoeH9ww3lv8EbTQrAVbIXnWaEZWM4Nj91NAflsu5nx51vURe6DwnoI4zqha2FxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BN7PPF9E4583E15.namprd12.prod.outlook.com (2603:10b6:40f:fc02::6dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:30:29 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:30:28 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 21 Dec 2026 12:30:09 +0900
Subject: [PATCH 5/8] gpu: nova-core: gsp: derive zerocopy traits on types
 shared with the GSP
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-b4-dma-zerocopy-v1-5-9d65b236783c@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: f1a2bdfe-fad6-40f5-49aa-08df5f12c279
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|10067099003|261009223027099003|18002099003|22082099003|3023799007|921020|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|11063799006|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	79V3wQfskfFlx16B8JpIOYY6VG1gfJBmS9gi8CjBv7zuXW57kaahm3gtAb8m28gzh7ujohbTf/oD1QoHW5AMxjJW5kXxhm/nSIxhey/WU2zJmhO6NVy2lXcLB+2uTLERJBbtTxZh9yGlyRyzNMdFKxrT8EwUc3xKl02vak9pTKhRGqRSiNTbgxOFN4hes9v04Q6+Ie6+jMdM8fXMrQPl3pwId8Uabd8nazLQeCXYU9H7CMcLpepzk0Je7a/DBgROIykwvE7rXuNwFU+sz+wFshQlHQJzgc8M8ukWNV6w3j9KNo2UaIPhCAvX2H2ZzyMgZGyloqsTXHOT2SXF+cqk+hueD6AI7u5eR9WDB0f1Zp+cVkAr6pNlDVhArY+AuHV++aitegVzX6GJt+7zgcbfk7kb41OPJcvNgHxV4sxQFdLzXzx+VeXoXMkgcVkCJlB6R5f5tEJ8FnsW8Re2ikvBDJD4HvDqRum0wjNCYv8/TFHpnqfifyZwgMmqTHSh0AaRFLEXFk+neUng7nCAXGA9raPM9hFnZ8i2yPiVvK+i4hZsEqViOPgf9D8LkA+kT/kFHbat1ioQYK24ZpxG2OVtn2M/K19J6e/3hBX8vhynh8XmHorYCc0oD82NGgNUsS2ShD4PT1OfccW5DqDu5B8aBm6c+HE/fsdcWewx7qUnMfjb6SayqJm6RfwFY6AbRqz8ptqP6W5pbq1MfOD8zhrFWA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(10067099003)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N1dKb3FreUhkM0xrWWE0UzZ1S3EyRDdaRUhhcWhRWVFHSXlpUTN3TEEvektl?=
 =?utf-8?B?WThISXJTN0ZKSnk4V2U4MnNtcTdKSDlSSGM2ejNEd0RsUHJVc2RtSmtkWk9v?=
 =?utf-8?B?UU54cWlFUTQ2eEZTVDVmZXdaQ3ZmUUVLL2t6K1NTeEQzMWt1bGRBUXUvR1oz?=
 =?utf-8?B?SlkrYXNOWURsNmFldWE2dEE2QWw2aXVaR2UyVDRrTWVMWW1wYk51VnkwZHhE?=
 =?utf-8?B?MXBSQ0dlTmhaT0crVnJpVEFnSkxTYlZxNWVlYk9mUTZ4dUFJemx0R2dXWVpv?=
 =?utf-8?B?YnQza1RPQmI2M2xSYzhZZFkrSGNKeVZEcWZ5MVhKanEvcytUSGFIYm41emJw?=
 =?utf-8?B?eE0ydzdmdlRrNWlSNUdESzZYeERwZmVhRUdhNXZHUEp2NWxuc0svY2NnUGtD?=
 =?utf-8?B?d1VVb3R5WXFTL1NNQnZSanBCL3NnSXZRcmR1TkJndlpZSDZDZFBoSFB5TVpC?=
 =?utf-8?B?aVVjODRZTkExTnk4SE1tckFpbDJZUlhNcTgwVVBTb0ZSOGxlb0VrS01YUEhk?=
 =?utf-8?B?Z0NVN3Y0Q2RJMmJEMEFoOG52NVJOSXJ4RGx6UEVpb1FaQ2FVdlgramR3WUhH?=
 =?utf-8?B?R0Z2bCtIMTBnclVuZXQzZVpuTDh3bXlZeEMvbS9Xa0ZZb1g2TGxucVZ2L1Y3?=
 =?utf-8?B?WDZyVEZVQjROemtmUEJnd0VYS2xDTFBvMUpLRzA3ZmM4U2swNWM1WUJqL2FR?=
 =?utf-8?B?WkpFdVAvM2hIK3R0bmxnd2NRQ2VyNWVvKzRoSnhQTHNUS3lsMXlHMlVQcStj?=
 =?utf-8?B?bFFwZDN4ZGxPd1g2NWNnZlFMN01GRFVpUGdLTUIySWJXWExMYWNWd0RjRjBE?=
 =?utf-8?B?dHljSVBYd2hVL2kvb2xsVmxiZ1RBOWdwN04zNzRqMFpxSU1rRVFtM1lCZTFY?=
 =?utf-8?B?YzNrdmY2OE1oT1BDK2FGMDNZajBBT1JmRVNLNzFVeGhvazhOMWV0MVpHcXlw?=
 =?utf-8?B?UjJoZ1Q0OWg1MkV6RUVYN3VwQ3dCcGRPUlg1VXgxVmlsSFdGOVY3M3VnaDQ5?=
 =?utf-8?B?TXVid1R0TG1wd2Q5dTFyNFZEdFZtd3orMjVlM3FsWXdGSzVhU29Tem5QaWtB?=
 =?utf-8?B?aUM0eFNEY1F6QTFxdTloR1JLVjQzNjFBOFAyWnFvZ3BtR2tZS0VGQUNXUXFY?=
 =?utf-8?B?cFFDMGw3S3JhclNkb0FKSk9mUFgrRmQxblJSN014Q3lqRmxVOEpXYVFEMzg2?=
 =?utf-8?B?ejhoRFIvYXl4TUhFVHo0bzM2bkREVlRKYlNGNFBIT2E1eU5ZV2Y1WkllNmxl?=
 =?utf-8?B?d3p6VTZyQUxITmdrMTczL2UwVDlhdUJZZUZ4RWtFKzcxOHh0MnlVRXRadE5V?=
 =?utf-8?B?cU9mR25YdUd2NjJhODFBSXN6QlhLME1oL3F3TUhtcFlOOWxHc0kwNnBiVFI3?=
 =?utf-8?B?bWNQd0NCVjFxMm9YcDFBcXFFSnBsMjg3UHNIQkFndHhmbTIrWXhSTmN6WENu?=
 =?utf-8?B?QTJ4dWpZVklLZkw3QjNKWlBKU0pGcjc5c3VtNm4ydGFoTmxjaW1kYWljMmg3?=
 =?utf-8?B?RlNiMlNqYnRUdkZBc1FNbzB0bmxZYTFCdXRxQ29MVm13QnN6L2ZhUkk4Rk1y?=
 =?utf-8?B?TWVEVWcxSzhsYnRON3NMRzAwK2NxKzdIZXA4REk4VGhYSUNuMnV3NFowc3Yx?=
 =?utf-8?B?VnliSHR5UlN0NFNjUWdVWjA1Y1MrYldaamdKQmVCd3dDNm5LZmtEWXlib0Jr?=
 =?utf-8?B?REVPak9HTDBVRUlOOU0vZTROZjZQMSsvZXZ5Q0VuNXV0KzF2UUxMV2pWMUNZ?=
 =?utf-8?B?RFluL2RlQnNtcVRFRkxRWlJPYnRNYnVDbXJhM1d0VzVsT2tNSmtrNU0wdGRH?=
 =?utf-8?B?T29tYi9hWVZPL0ZOY1ZrdjZoZG9lM2lUblNsTlBoMGxBVXZNQjBxem5BUzhH?=
 =?utf-8?B?ZlozVFZPejh0MmMzZ0c3UFRKeXhmcndJdStaUWVKa3Q0NGlRMUhnWjNJdENI?=
 =?utf-8?B?RDg0RXRRV0prSjVMOVE3VVJDQXY1QVJpdUpLNnpFK2g4REdYSlB1aHlBK05B?=
 =?utf-8?B?eG9Ia0hUbGJWWW03c1VYV2JNSURPSDRDeE9jZGxKRXdsSThwSDhPVjdKaVZl?=
 =?utf-8?B?Qi9heFVTeEM5QUNOUEZvUmhxcS8yVUkzZmNwWlU3bVFtdXJRbHlYNUpGQXp1?=
 =?utf-8?B?cU93NE5PdXBqODlzMGtzdXVITHFsMTVsOVN2OFowZWFVdmo2Sy8vUE4yWjlw?=
 =?utf-8?B?a2pqN05rSGZGUWR3SWU1RFR4NHJudnFiT3R0emFQdG1ldHBDZHB0UWticzZ1?=
 =?utf-8?B?a3cwMVVVUUFMVU1jMWp5SlExYVlPY0twZVEzTFJYM0RzQ3dKd250UGtabEJ2?=
 =?utf-8?B?dXhOeDYxUlFYODNFbkJINnUwYmJtakZkUmVlRm5DMDhNbHErbURxWm45SjNJ?=
 =?utf-8?Q?dfxU7ivgAC70eZeLg+6ucC7bZtEU1v2qru0ESdGHaqFfx?=
X-MS-Exchange-AntiSpam-MessageData-1: 3jQQC03PRM9VCA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1a2bdfe-fad6-40f5-49aa-08df5f12c279
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:30:28.8635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gtUHb9hjbiIFZQgyMs5SICdNtAtpE7WeGtVpCQ893cQKc/hJJOw9BKyl2XkqsET3XmIQ5MdJ17R+jf8E3jrgfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF9E4583E15

A few message queue types are shared with the GSP through a `Coherent`
allocation. Making these types usable with zerocopy is the last
requirement before `Coherent` and `CoherentBox` can themselves be
converted to use zerocopy.

This requires adding a small `_padding` member in `Msgq` to make padding
explicit so the `IntoBytes` derive macro accepts it, illustrating that
using zerocopy's derive macros is safer than our former approach of
implementing the unsafe traits manually.

Link: https://github.com/Rust-for-Linux/linux/issues/1241
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq.rs | 5 ++++-
 drivers/gpu/nova-core/gsp/fw.rs   | 7 +++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/cmdq.rs
index 8d2b29f0e2c0..c6b36876a1b7 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -96,7 +96,7 @@ trait CommandElement {
 /// This area of memory is to be shared between the driver and the GSP to exchange commands or
 /// messages.
 #[repr(C, align(0x1000))]
-#[derive(Debug)]
+#[derive(Debug, FromBytes, IntoBytes)]
 struct MsgqData {
     data: [[u8; GSP_PAGE_SIZE]; cv!(MSGQ_NUM_PAGES)],
 }
@@ -111,17 +111,20 @@ struct MsgqData {
 ///
 /// The queue pointers are in BAR0 registers, so `tx` only contains the queue's geometry.
 #[repr(C)]
+#[derive(FromBytes, IntoBytes)]
 // There is no struct defined for this in the open-gpu-kernel-source headers.
 // Instead it is defined by code in `GspMsgQueuesInit()`.
 struct Msgq {
     /// The msgq TX header, which describes the queue to the GSP.
     tx: MsgqTxHeader,
+    _padding: [u8; GSP_PAGE_SIZE - size_of::<MsgqTxHeader>()],
     /// The message queue proper.
     msgq: MsgqData,
 }
 
 /// Structure shared between the driver and the GSP and containing the command and message queues.
 #[repr(C)]
+#[derive(FromBytes, IntoBytes)]
 struct GspMem {
     /// Self-mapping page table entries.
     ptes: PteArray<{ Self::PTE_ARRAY_SIZE }>,
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index c95e4a16e7a5..47e08ea66b1f 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -122,6 +122,7 @@ pub(crate) fn wpr_heap_size(&self, fb_size: u64) -> Result<u64> {
 /// Structure passed to the GSP bootloader, containing the framebuffer layout as well as the DMA
 /// addresses of the GSP bootloader and firmware.
 #[repr(transparent)]
+#[derive(FromBytes, IntoBytes)]
 pub(crate) struct GspFwWprMeta {
     inner: bindings::GspFwWprMeta,
 }
@@ -334,6 +335,7 @@ fn from(value: MsgFunction) -> Self {
 /// The memory allocated for the arguments must remain until the GSP sends the
 /// init_done RPC.
 #[repr(transparent)]
+#[derive(FromBytes, IntoBytes)]
 pub(crate) struct LibosMemoryRegionInitArgument {
     inner: bindings::LibosMemoryRegionInitArgument,
 }
@@ -385,6 +387,7 @@ fn id8(name: &str) -> u64 {
 ///
 /// The queue pointers are in BAR0 registers and not in this header.
 #[repr(transparent)]
+#[derive(FromBytes, IntoBytes)]
 pub(crate) struct MsgqTxHeader(bindings::msgqTxHeader);
 
 impl MsgqTxHeader {
@@ -758,7 +761,7 @@ unsafe impl FromBytes for GmcApiHeader {}
 
 /// Arguments for GSP startup.
 #[repr(transparent)]
-#[derive(Zeroable)]
+#[derive(Zeroable, FromBytes, IntoBytes)]
 pub(crate) struct GspArgumentsCached {
     inner: bindings::GSP_ARGUMENTS_CACHED,
 }
@@ -795,7 +798,7 @@ unsafe impl AsBytes for GspArgumentsCached {}
 /// must all be a multiple of GSP_PAGE_SIZE in size, so add padding to force it
 /// to that size.
 #[repr(C)]
-#[derive(Zeroable)]
+#[derive(Zeroable, FromBytes, IntoBytes)]
 pub(crate) struct GspArgumentsPadded {
     pub(crate) inner: GspArgumentsCached,
     _padding: [u8; GSP_PAGE_SIZE - core::mem::size_of::<bindings::GSP_ARGUMENTS_CACHED>()],

-- 
2.56.1

