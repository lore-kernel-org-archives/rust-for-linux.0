Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797946642;
	b=k994yTETC/487WrDyNp//0i+NZihMeBUS1jhMrYMoTdHIqPwCV6DU5YG0BWQzt/s0mWT
	 tvPpNLkQ/G9R3gy41wXzVlJfgVAskd1/K6sTfaxdPhMDddHwnYyRqzU09TWs6QJxOkCJl
	 FcWzfUj7Bm42t/OR+HvOO/mrb9MkOBvQyDvVz5twVN2s4lGyf+GdsmuSHgetcHXClXT0U
	 v6Rwz0rzoE4U+RUDSmP8ftHnMjpQwyii++CjrvoAm8kwQjOBVvPUz180BQbzTGdLapj/a
	 dBlqKfjBV6hPyZSwZjU4yNNaYwYquuCw5cGzNxB6EMttzX1JsrceabgEe0htaToKGew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946642;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=yYum0NkmVEne5R/fmOhIZWp/48+pAwPEBpVtKgoEPkg=;
	b=NHIfPtizLZaWAN8JTWuBAe9VJkxcmcboehscDQ4RNI7Fcc98fNVAfUiSUrVnr4Kudcsl
	 NbfqcbgaXaNuVX1BtTf5PuLQKrs4yx0rwTJ4DvBJKKmEcw4SWKPUKI8Bfh+eIPDfwTXPt
	 OugTg2BR9L9NOPWIG90Hx9s6ETpGJYEf+885+HlpDDSn0vGbGifHXqpGRVpy+DsSxDE7t
	 MOnVBVusXpTPjwAbpfzf5NqlUH+Fa9uIJplXLSa3WAsaksnzLO+s4o45wTHMSo0wMACpm
	 4wJf9je37QI1l7jUrwOW3eOxQrHsmTKfVsWZkLsCSgnZMl47WT+eapbguEsnK46V8kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHp3JwJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.28
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012028.outbound.protection.outlook.com [40.93.195.28])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18D8606A31A;
	Tue, 22 Dec 2026 13:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHp3JwJo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GI0acLU3pCNeha3b36Qb0v3y7HwoillXiRs6ZudASoX4NO1ReGOt3SjjRpb2sAoj9+c4eBXmqVblbSzmQSrvATgabYHCnxBuSS/t3S7LQgwF39PGGxBJvMsERwXcIvSTPfcqaPhu+v7SNN+aQoRS7ol+RYLQhL0untgutVQIPPPL18Z3iaEVjLU7mYtwPhyJcPAAKd8Mf2P47kh9xT/ZoM15X3q7X9GYRLjP6pi4d9draQjsHSMoyWerUR3isHnPoclIjr+ioRk+ZOafLJE3+rXRW4s1QA4fv04poQRizhhr1xTi5sS3xzaLFqGy1thUfwOH1hCqZ6DEo9B4h4FfQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yYum0NkmVEne5R/fmOhIZWp/48+pAwPEBpVtKgoEPkg=;
 b=gauNd2l9xn7p75bs5AhX8KVbM2oZEj7Y2Fp2w8ju/RQs5zsM5/sYF6CGhz9QYnbuuDC3odyC6Y9xxCezoca1+F9ut27yuDwBT5eIY/fRBt/DtNnWMtrDYa46SQgZ5RoCThIUxlsqxBhL0ueF+iSxUrFhgtQgWGrQE5KVGG1Oqq+C21npOMExhGR/HiFz4sP/bx38pb8ih6HdZ+tfSySU4JgjKSvVUr+/kWikmlrNWpZgKNfjR5ECa6+0rREHJ6YZzZgYA/DnMIWc3Jg/r8CQat/MtBj7q+WwHbjINQ8Q1KVSA+OvKP0usAKK5/0RSxXFgLFiGkk67Wamd0WvLQnfvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yYum0NkmVEne5R/fmOhIZWp/48+pAwPEBpVtKgoEPkg=;
 b=hHp3JwJodVcxSc5WtLK22d21ZHbA89EOAppTFqdkyAJp1iZoefQY0rYsvgdpTDcaJRF62F87am/YNBxCu1uC7Yn0Lq3yOdQv7iRnpbP+ToAzd+rxe0AqnG3vK4UPGtfnx+LEGbpkBcHGyZpgf4/+KLuZNq0pwWcAAyz+LIfp5h1I63gM7+UYeOD5DTprWvR9sxcFU4Q0K70aQwUb0GFdq/PrFaPrwyXXfu+GtUeGPDzkzaS7Ym30LQCtHt2SZDYKmOIhT1V0QSEkvXqZ1J9L0YjQYurY5JxYPtjR6s2t2R1IsqldytYE2koa/yowazucx5XhYH/jGhI9DMDlSsQDrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by BY5PR12MB4066.namprd12.prod.outlook.com (2603:10b6:a03:207::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 13:37:18 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 13:37:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:37:14 +0900
Message-Id: <DNRAW1FPG8RW.1SYLBU3XEJI7Z@nvidia.com>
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
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Gary Guo" <gary@garyguo.net>
References: <20261221-b4-dma-zerocopy-v1-3-9d65b236783c@nvidia.com>
 <20261221145024.26126-1-ojeda@kernel.org>
 <DNQYBGNXYNY4.5K4A4QSHVWN9@nvidia.com>
 <DNRAGQ51MB8G.4A3PG926LPXA@garyguo.net>
In-Reply-To: <DNRAGQ51MB8G.4A3PG926LPXA@garyguo.net>
X-ClientProxiedBy: TYCP286CA0209.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:385::12) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|BY5PR12MB4066:EE_
X-MS-Office365-Filtering-Correlation-Id: e10ec51d-bf0e-4a2a-31e1-08df6030b270
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|6133799003|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FDGEdKS72vXWaRHheolGtZIHyfMU+WKj/+dqsI7ixU/BOhqT20VxsSLJ7muNBKZvh87OcX7Dr9vDM3ybuZRJR2VxaYBEpNaQFbyDi+3D8SehJA5l7JTUyl4MMpaOkOAEPqIbhkQxj1egiKzvEcMOEFOQ1hailrgETv0Nvd9ckc1vyNnuMPWuTqro1d+kj7JQNxlI3S/Y+IyvaEr7ExeNV82mPxlI//Wi4BElXIMKRo+0LQieyXLSbBqiMTHxwVv7CkrT93E6RXgNyEkg/z1v6lKCKfhCpvZpWWUemcNdyzGR3Pgzi/SElzxahZY/lTf/MKQgVlt9mrxBirYuv6jszsE1SRmxGbAjTQYOU/R3918pi59b+aFwculvDFDr0T6Ma5bvwANlWMPz6S0Gsw+ww4uYk1uJ7ptJUGZ/ZYp0RTm+hIZqAdptnlV0j2H3evOZyL0tH++pcf+4sAiGCHSUK3FLTPgUMtiub6WdBxBzrNvsg65kYcXGQpLzBvjRuIt9GtD+Gv6jeJY/t9x2h4y0yaKPbetjKlBY7L+DTXW7FT01KR3NtjVCIR6qqFjcamCrnUlWhNOXSywr7etqSusDl0wCfExtiWhNGHow56B0jic6IA9+16lIsprdpmIqlVJWWOHjzsuYQ60Mx2HSrVt/CDcV02eArUpARZym5ehIjgs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SjhzMU5LZTZVbUNCa1Bnc0d0bmoxUU9ONlJMTGVTbVVxclkwd3RacUtnc3lB?=
 =?utf-8?B?b1dRWTFhSXREZWRua3NBMXQ5Q3RrU2U0MTZqcnhFbWFVaTlDbWN3SXhsRnlQ?=
 =?utf-8?B?d05YRm9Vak1uQ3A0cHhzQWkxY1V4V3FFVVk4cWU1Z3NtdVBxYU5CcTEzVFBw?=
 =?utf-8?B?L1hWNFZGR1RVb0Y5U0hVS0lCbFArQkdFa0dCWm96azJ5ZFBEbThKdExlaFRs?=
 =?utf-8?B?cUdieWpGNWJJU2FkSDdSZHB3bURPOHJGWTM4ZVdNNUtjNTJNQlV5NEN2OWpC?=
 =?utf-8?B?WkRQNk5XRGFrdTdoS3Y5WEw1WmhCUlA4Y1Qzb2MwL0s3M1JZdEkwdk5OZ3Ru?=
 =?utf-8?B?TnRJYncwVjZEN1YxaWt0bmM5T0IxcExJYkx6QXFxZDJZM2hIOUlNMHhEell6?=
 =?utf-8?B?N2xIUW1PVnIvRm1rVksyZ09vOVErTW5TYkprT2Nkb1NOak8zcU1pZzQ3ZUF4?=
 =?utf-8?B?UHlHM0diN3N0MlZaTXM4TzlVNjN1SjRZc2Zsd1ZSOFNpMFRGS1JFaEVXb1lu?=
 =?utf-8?B?eUNWM0sweXZjUDdVOXU5SjZ3cnB2MnlaTTZHNlB2aFZpNVpOdVgzdGxkcTVm?=
 =?utf-8?B?TFVGU3hYR3drZEZmYUpSdFFoanpXSUJ0V3JjRFYza0Z4K0J1WjNCZU8zWGhR?=
 =?utf-8?B?UXJBa1ltNy91aGtqQklHbGlWdVdMQjdBWWlkUDdlQUErODlEVCs2M1crc0o1?=
 =?utf-8?B?cmw5c28zbDJjMWZCaXZBcWw4QVlycElBSzFtbTc5Ui9mUGNQSWNCNEFHM3Bw?=
 =?utf-8?B?U1h0bWJqcitEM2lqbUt6ZDdIQ0tpdTZ2ZWJJU2s3OTZKR0N6ZFpBSEpZVGln?=
 =?utf-8?B?UURMT0JZRU9RODNkdllaMGZVZ0I3aU41anZhd2pCS1FUZm1YZWlkNXRyU2V3?=
 =?utf-8?B?d2NKWXJmNFh6QzNPQ3A4SFphOHNhK3ZFU0NVcTVEeExadloySU5sQ29lbFdX?=
 =?utf-8?B?V0k3L3BPU0VnZEFyLzNzT2tnWmphVUMzWHY3NjhOY1ROWjN0THNxanlydXB6?=
 =?utf-8?B?cmVrMXNieDFMNm0wM0xwcEhrMTRKVThvcmExTGtHR0c2aG1TQ3orUUFUcjJp?=
 =?utf-8?B?T2xGK1MwQzdMSjdodjZUb1MrOUlJZnVYbWgwWld4Y01nanlDdG5lMVlKMTA3?=
 =?utf-8?B?SkZYWWQ1VUdNaWd3Yyt6UWJHUWFlWmVYczMyUWZ0RkQ4TE9Na2MvUkNybGtN?=
 =?utf-8?B?YlhmdFcvZHlrUEI4aTQxbTJzVkVEVDFtTDNEYno4WTdXUXhHOEZvMGpsdTg3?=
 =?utf-8?B?NnpyUU9Vd2dVZkNyWkg2YmJKMDVhK0NFL0d2QUxYQ2ZMbXF5dXc4UExUNGVW?=
 =?utf-8?B?QjhENFJ4bFRSekVDQXBXeDFpUENLbUtqQ1BUMmI2ajNGT1ZNWjR0UGZOdkw2?=
 =?utf-8?B?elhpckJqU3MzMkVDZDlwZzBMWEM2YUh1SG1iVGZMb0Nsc0sxK3g2bFFsWktV?=
 =?utf-8?B?cTZVei9VQU5NZDFMaktLTGZ2LzV3V3ZBTEYxOVFtQ3NkZmNENEVCRjJ2Ly9x?=
 =?utf-8?B?MUxLMUFvMzc1b0c0L2FZeTRMMlhKS2I5ZThsL29Fb3o1ZHlhdU1LUE11WldN?=
 =?utf-8?B?VmtUNlhwM0Y3ODFNTm1OL05nRndzSm5DSmVKeWRHUjlLQzNULzREWUJLZkdT?=
 =?utf-8?B?RzdaV1pSUUxHa3pHRy9CTWRwa3IzUWV5VU5MMklzQkZOZ0dyZjZNSkgrUlVL?=
 =?utf-8?B?a3h0NHo4NFhLZGVFOEFFUkRtVWt2b1d5RCtzVkpSWGZDTWcxVVI4RzcybmFC?=
 =?utf-8?B?cjh1cGluOG9UalF3WFRpc2RKZUhTNkNBaUVrejVQT0k1MGpmWkNvUmJMUVY1?=
 =?utf-8?B?ek1zdGRzNUJFckZ3T1BRS29tVVVtZjNvQVVOWVNrVnNSV25oZWpobjdWTmc2?=
 =?utf-8?B?aXNoelpkdGpjSVh4aVB2SFZxNFVZS0ViVkxaaDVZOUZnR3I2dGl2WHFELzFS?=
 =?utf-8?B?TEJCbWJlbkNHZGpEOVZQcjNrWUliRVR3aklCSXgvMmN5OTcwaWdLZXV4dXh0?=
 =?utf-8?B?VVpxSlFORXZUS1phZUVoay9McEhGT29TWDZrT1B2UUhISHZvOGZkSUptTzhV?=
 =?utf-8?B?VUF6dStPZlBMdDA5RW9LeE9SWGhsVmdSQWJPdzdpNG5WUityQkpieFRkbzcx?=
 =?utf-8?B?RURmNU1uS05IWkw2Mmg5K1ZqQ2NST3R0UVJFZXZ4aWhYOTNyK0MvT21QcXNR?=
 =?utf-8?B?REtURVZWM3Z4aE1DTzNoWGZBd3NJZ25kR3ptbkptdGQ3R3p0ZmcvdDAxazFZ?=
 =?utf-8?B?QTlNUXkyOVN3TC9BWTcycFY3NGtUb3Y0THhhVWV4RTBKS0pPQkI0OW0xbHFH?=
 =?utf-8?B?UktZNENHcHB1dklYRGdKb1l0QXV4Y3hncUpaT0ljOWErR1Jwd1I4MU1NZThk?=
 =?utf-8?Q?Wsu2gFc9l06pauWoeDUXDXwNi3OMvYPJ9dkzqT55HcHGG?=
X-MS-Exchange-AntiSpam-MessageData-1: 9GXFCeJoiy9oNg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e10ec51d-bf0e-4a2a-31e1-08df6030b270
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:37:17.9840
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +eYaqtZdto65pTuEmDG6qoJ0fVQ6KhcgSzx4SDn8AMYbIbpq1fp2vzZvN13YHbsl2+pYsGMsBd2ilpHdDDTK1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4066

On Tue Dec 22, 2026 at 10:17 PM JST, Gary Guo wrote:
> On Tue Dec 22, 2026 at 3:46 AM GMT, Alexandre Courbot wrote:
>> On Mon Dec 21, 2026 at 11:50 PM JST, Miguel Ojeda wrote:
>>> On Mon, 21 Dec 2026 12:30:07 +0900 Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>>>>
>>>> Enabling `zerocopy_derive_union_into_bytes` is the only way to switch
>>>> these types (and the code using them in Nova) to Zerocopy. The reason
>>>> why it is not the default is that the rules for unions are not
>>>> formalized yet, but it is believed to be sound on all current Rust
>>>> toolchains, and is actually safer than manually implementing the trait=
s
>>>> since the derive macros at least statically ensure that the types have=
 a
>>>> safe layout (no padding and variants of equal size).
>>>
>>> Cc'ing the `zerocopy` maintainers:
>>>
>>> Cc: Joshua Liebow-Feeser <joshlf@google.com>
>>> Cc: Jack Wrenn <jswrenn@google.com>
>>>
>>> We discussed this recently with them, e.g.
>>>
>>> Link: https://rust-for-linux.zulipchat.com/#narrow/channel/605308-zeroc=
opy/topic/x/near/637500993
>>>
>>> as well as in a call.
>>>
>>> If we are going to start depending on this anywhere, then we should
>>> probably mention it to upstream Rust too and consider enabling it
>>> globally.
>>
>> I'd advocate for a global enable, the alternative is not using zerocopy
>> and instead implementing the `transmute` traits manually, which as patch
>> 5 of this series illustrates makes it very easy to not maintain the
>> required layout constraints (e.g. no implicit padding) that keeps it
>> safe.
>
> I'm hesistant against global enablement. It's quite possible that the API
> surface will change (perhaps by requiring a `#[zerocopy(unsafe(IntoBytes)=
)]` or
> something in the future as a way to promise that the safety invariant of =
the
> type to the library, so we should at least have an easy way of auditing w=
hich
> code depends on this feature.

Is a nova-core only enablement ok with you for now? I'd like to move to
zerocopy before we merge the vGPU code, and the next features will also
feature new messages that will need to use either it or the legacy
transmute module.
