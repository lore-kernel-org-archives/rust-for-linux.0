Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798028156;
	b=sAjxLBSkExeezf/KQBNxF0HIXznATh044cDKvyrLadWHKhjqL50D+SfFUUgcd0t3V9TA
	 bTY7sl8G49+/h4DNydGQAOfvFMOzxGCg7gbIlSUbhn2U40uaBynG0D8KWDtBYVjCQwXQv
	 ZSOB1TlYRVUkB72QhXGRhTTRAyKZU6ATcLXzKsvhl1AU7TPyeBxeHaqxrGvFy5AuM6+Yu
	 //FERPWB5szDl9OAqSy+rN5Hx1jiB4WbQHq1IlsCY8dmMJ66qlCVoubCKNvVVoIf8KWMh
	 lm3KqtBqP0B6apPUX1I/Q19wz6O1HgdL98uIvCuPX3aK3znI7o598YFA9uklo86FLpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028156;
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
	bh=8exMC/ZLIbJFRm65gAQGnzGcFEKAXbzzdOPieYCmLOY=;
	b=hJzmji8C/2QY0R4NbxVXcNwIGr/lkPopkDz/IWBKwYEUH5JGuZJeHYDJM2uueRBVEh15
	 BE2BJzyNj1+90ouj6tcbIjhH5T5sYrcDpY3fjfY3YfO77o4gIGlzKI8n/7Vc30cKA+QZ/
	 Jg/GWKksPj8nf1CHkEvYqv1O/XzbXSjOAbC7akfCRXTlKT8pBnxUMub6o4L0UfkZi82lQ
	 3z+b9dO7Enmpd1l6RoumXqYIO+4baIMgBT4Xv2UfYmdwEJWTDkE6Gy1PABM8TGKdjBV31
	 3TDQQsTwNk3AvLvWchUSy40M7S512YaNDX3Te8U3lHtDpqJq02R9DKvLo8gA0T/Ndjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N0l0Wid7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.59
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012059.outbound.protection.outlook.com [40.107.200.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6AF606A31F
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 12:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N0l0Wid7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BidXl5y/k76uZS0klbj/313rKZcExFUj9xAaap7uKQWbbVk7q5/UMA02i7WtXMD3/0Lxis7sLuc9Y+3DyPi4wX8n8Z0O3CAxkp7uxOGrthQf9U5GRQ0C+LtbPCv6gkUyApTxJhSBMhvN/cxsvVr5y5FSZeLL4G/MoJRonjGTsir9dZNi4avWipjDvtSwIAi1jY19Dpusj3VO2C4XknccpI3lfXb+6EfVIzHHUPfZOCkZOGOkBVc0vd0U+y/Tj+1QWG/aoSslMzV5WpDfPd5WTllR5QqaeG3xLyer5jdPiBtciBKxT6YQIjFccg+ijZKbxtOzvzimg+G1ieb3g2J8YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8exMC/ZLIbJFRm65gAQGnzGcFEKAXbzzdOPieYCmLOY=;
 b=WZenGZi3KsCdSFXJCEd6BH6OyC5u2X1Frdga2t5jKz2RVnCctevI95120XItscZLKMPxuVdWWS4Qi6mcIYdfpikIfQdRjYc2P+hHFjn71N7/uVa2Q0tPYupRz9VyvhzN3grFRcdpfS9gEwyM0ziCcAAKdhmhK8OiGY3IM6kB6xRKSuI8yt64rYdyBHd/Cf/AeJNx1Hs+dYxRPrWvswsV9aQnvqkxwYFkOEKqBoqDE1Txj/ojHbvcKwwaVvPywD3LtB+TfAZkzdE7438WcCNeCECfF6AOLzeMXhFQ96v1R4OVfPIRVC+AdZrc8kpUzT9C0WjsWtiz9GYp/oDpUrt+eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8exMC/ZLIbJFRm65gAQGnzGcFEKAXbzzdOPieYCmLOY=;
 b=N0l0Wid7hseLS9QYzbRAv5HE2lx+OU5QcjbLqCUVBNbYnFwdk3lKsHSYBc+WDzWmao8EcrG8exgBxsfSCWbtxlmfRfaJGxeAbizgLEN5IqI9w50xzsdkws2CKHYU8Fl5JWXSB0vkG17a0+TKihzl0LOBaTUZoGu6wqyyzXBopsaKPVFkQwztEgumALhmcUKlhC0R8TT3dGcC48SRLCBdLffwS2X7cBwCyD43+0tiL5yH44IkGeMf0MMjObWne0KHV/dYU6XgYLLtFYssz+nHPZgx5mey8mwNYTq9st4XSAga82cgokQtVY5S5XoWacmnuBrBJGRnIVSsJ+nC8FXnWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH7PR12MB7355.namprd12.prod.outlook.com (2603:10b6:510:20e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:15:52 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:15:51 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 21:15:44 +0900
Message-Id: <DNS3S6HXOLH4.SK20OF4SPSN2@nvidia.com>
Cc: <dakr@kernel.org>, <aliceryhl@google.com>,
 <daniel.almeida@collabora.com>, <ojeda@kernel.org>, <boqun@kernel.org>,
 <gary@garyguo.net>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <tmgross@umich.edu>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <driver-core@lists.linux.dev>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH v2] rust: io: restrict resource request flags
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>
References: <20261222204515.1711593-1-georgeandrout13@gmail.com>
In-Reply-To: <20261222204515.1711593-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: TY0PR03CA0014.apcprd03.prod.outlook.com
 (2603:1096:400:97::13) To MW4PR12MB6873.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH7PR12MB7355:EE_
X-MS-Office365-Filtering-Correlation-Id: 545c3e4c-47c6-40d4-d4bc-08df60ee7c44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|10070799003|23010399003|261028144727099003|261009223027099003|3023799007|10067099003|56012099006|22082099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261026140227099003|11063799006|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	WOFVEjkZ5eLwbBLPOYrbT8YXnIlHk40fV3YXgWoAdEGGjU+islQ83MtF7fS2EpN+VBRuXEvj11DZ0zJrK+Rm8SpPxjOEPEhMW6pwLgxrXpxEBex4AMCnFtp7rh6EI+cth5e6qSTiYLxTygRvM1ZkT/6GVcZe71lbk1rgwzgrk3T3W4t5pm83ZBlM5evz2ln8oToiwBpRXL4qmVhsR3ge4TIzMpRxZjxWLCErckS9JWX3v+HMXNkPYQxMR63xMFNG5cL7dDPP+VwpwStdm5dqSV8Qp2ybY/3oqEpqg4xVJTpp+S7J0O1x4s7Z8uXxiwEjlUgwPb/XeOLEe9I1dW4Vo402H5j2kc2M/4dZKxh/YsMB8a8+Yjrxe6LzHMxdvzC+cPYwWAeP2OFIhifFDgWZ2T6c3MVGPLLJC28Z3aejO+23pdevHNKn7B9sjzXKmOvesz29Z+SimEio0cECfyRbmy2zTCXXpg4J14fgcUtKie5pXRZDUu1f2p0lvoKEj1KUnYUfaXy68ImZDUzyTZ/LFUzaIRKD4IbEPAKnuM1rEfptksyCpQ8BcA0qnLqhSfq3N4SwgLeFq1ycCJPphK9f3EhMr3jxPqbf0rRxXIaiTu93R7gfKkp9NevI6PfGIHdMpOuIt6BoYHbGBY/ZUKy0Fzt0Wvc76E8RU6lRe4cjXNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(10070799003)(23010399003)(261028144727099003)(261009223027099003)(3023799007)(10067099003)(56012099006)(22082099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261026140227099003)(11063799006)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VU9NZ3JYazE3OVUveU53NHdkRk51bXJoSHFFeGlrSTFISnZnL2IrRzVKUWlW?=
 =?utf-8?B?S3pTNGdiSE8rbExpN0N3aXljYVRKaWRXcjNaTXdkMHFNbGtqSVRRVGJXajNS?=
 =?utf-8?B?M3BrZWtGT1ZZeDRDcTVEb20wNEx2VVdtTXJJQWVIZDNIOG8yRlZEUzR0clk2?=
 =?utf-8?B?cStoOC9LMC9UZXQxakdpZnJZT216OXNpRnFINXA1WG9ibHBET0dkWHI1OGEz?=
 =?utf-8?B?eWRMbHVEQ2RjamlKU1BJdUNRNDQwc2xiL0hScFpUd1k1ZzFlSkVKRFdsbENC?=
 =?utf-8?B?Q0xpdWE0Y3llcVZzODBSWVNmb0owZXYrUWVSUG1UOEk4cHRXL0Y2S21xR3Qx?=
 =?utf-8?B?dFZnWGRqSVMxYnUrNmJ4M3lad0VSR3k4d0d2RS9xWld4NktVUVorekpNdElp?=
 =?utf-8?B?U25LWnZxam5nKzRTN1dDeUYxVlhYTWpTNkVOTVRHV0FEVkFBYlladTB2eVBh?=
 =?utf-8?B?aEt2SWVCM1RiRi9ETk0xOVlDZXBZVk8vSHZUdWZqeUVMVzl4ODlKS01COFJW?=
 =?utf-8?B?cXU0WWxydm9HbzBIT2VaZFVET29HRzZoMHlETVlGUGpBclArdWZSSDI4akpQ?=
 =?utf-8?B?Y3BiUWhhTHYramVGVFBkbm0yRWcxQjhpemsvbmVSYlRmL2ZGNnFMcGxoczRX?=
 =?utf-8?B?VDA2NFpDTGtzOXk5YzhsL2pFcWVPc1lUcEd6RXg4R1hVM0lIa2hqYkhobHBG?=
 =?utf-8?B?Y3Jac2lLVVowM2JObVRHRUpKV1E2bnF3dkdyN3lyRnpOLzZGVWZQUXlIbEZC?=
 =?utf-8?B?NzI4bkg3bHA1VXZUZmRuRXMwQmEvL2phT0w3ZXNFREM5UC9xTzlhN1dZclkw?=
 =?utf-8?B?VVlBUmZSbXp2UEtJTVNBMTFqb3hlY0xnaWhKRDA4cGt2R09BelY5d3hwMG1E?=
 =?utf-8?B?Y2RkWGg0OXZMeWNrOEtPeGVibkFvSTBlbUdlTkwvTHhScklWYlVYbTRrQXBJ?=
 =?utf-8?B?OG1VQ1NYLzNyUU82QjJ3V0RYZ0ZndWZjRXllS3o3WVdrYXVYZnAvZUdsYlA1?=
 =?utf-8?B?aG83TXA3RXFzNGJJMWhkekQwQ2puYWhPMUduNlBDWG0rN1UyajU4c0tBSHFi?=
 =?utf-8?B?NTNDZlpEMWRmQk1NS0VoVXlvN01STzkwNVdTS203L1pGZlpGTTZTeVFkUy92?=
 =?utf-8?B?aWtFOUxJSTJycnBiVmh2RGhKdzNKOUxnTlZxOUtQMDZLdXdxYnJJOGlydVFZ?=
 =?utf-8?B?RDZXOVk0VVp2dXNNRTB1czd0T0FsNHc2V25Vc1JqajVMYXlwUWlGcEY2ZFYv?=
 =?utf-8?B?cnA3aTU1OGpWWEVvZnBlTHFrbHBjQTBSTkpCZVdCMkJMRyt0dU5CeDBmak1Z?=
 =?utf-8?B?M1B1dDVpWVVWL1BaTjFXNTBYVUtHdmdwVWZJRittZXhacUhRTDB2Y0ozNkE1?=
 =?utf-8?B?anNBTHovRWNkUXBXVFZ3cFAvZnBqNmpuZVdPUTNFTWJMOG9BQ1g5aU9GSFVG?=
 =?utf-8?B?aVhkdWJOSUQ4dnMxa0kvTW9YVFhwak1IdXVqYlpZUXl0YmJhcTJPMHAvSnBr?=
 =?utf-8?B?bE1NdXJWSnQwTWJPNHpMYzltUzJXZ0tLMXg4amFlU0ZCUEFkRzNTR3Vja3BP?=
 =?utf-8?B?N0RBdWIxQjJjaEFnV0xhZUk5Qnh6WW1FbXJtakIwbllzdFYwVXJjY3dHclNO?=
 =?utf-8?B?Sm1mcVQzY2VnMzBCOXlpTDBlZkdYZVB0NUs0eDFMaGtKeWlXeTJhU1hrVmVu?=
 =?utf-8?B?am5VNzl2MTJwcG9kMzRlb1l1d3FSTlhPcVdwWWZCNnUwVXc4SjJNSDlVRU9i?=
 =?utf-8?B?bU54bmxFV3hPTlNUQUNnTVAyVzR2dGJmR1g3OGdPR1hoaVUya1NPamhRNGQ3?=
 =?utf-8?B?bXAxc3JHRE92aGhzTnpCVDloVWlaMkhGU0t1TWVhVGRXUlVPTHV6ZnJDelpJ?=
 =?utf-8?B?dWVRam1TQTJ0d0JLR2l4d3JSWXp3a3JGeXhCQVQ4N2JnN3ErVXZrb2FEeUJt?=
 =?utf-8?B?OWxScXJxazk0VTI3STZhbmk3cEZVdTQ0VlBFZHltQnIxVFZJeVBjaHduVGpM?=
 =?utf-8?B?cGRxVUJWTmp1MW85T1lVNHphcHJEWFI0VEpGbGFHR25DSHBtNkkwck9uRVph?=
 =?utf-8?B?OVNsdzQ0ejJtMUw4ampPTCtqUUVDZzBHYWgrMzFBWWxpa2hRYThnVXFSRVZC?=
 =?utf-8?B?ZkdlOXd1elA1aVRlVzJ1U0NXQnFrNVNOaG10djN5M1Z1dkFEUk96U0JoVjVV?=
 =?utf-8?B?ODYvM240ai9ETGtpc3c2VDlYck0wTEZVbVk3ZWNvZUEwcW9DSDdma1ZLZHdX?=
 =?utf-8?B?R3kyS2hRWmgvMTVYZFJtMGppTDFoUnpmQlllb29naHI1T2FEbnJpR09INHM3?=
 =?utf-8?B?TTE1Um5xUXVRZ1VNTktwVnZsYlRmR01FSTh0elYxNlRrUWQ4a0ZWa2VFOFJG?=
 =?utf-8?Q?akDwD6lRZ5FXEGgxvehNHVceHonkl/VFpYKIJRSaWoXEw?=
X-MS-Exchange-AntiSpam-MessageData-1: T5bPjzljLmnZ2w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 545c3e4c-47c6-40d4-d4bc-08df60ee7c44
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:15:51.6665
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VBMkMiZEiD/KKWrA7xLDD0UBhGnA8oNqocUAFKJIYke6Ml7+IuzXihmowB+9MVu+JsCkfjf2pVN25hYqCeCd8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7355

On Wed Dec 23, 2026 at 5:44 AM JST, Georgios Androutsopoulos wrote:
> Resource::request_region() passes arbitrary resource flags to
> __request_region(). This allows safe Rust code to incorrectly mark
> non-RAM resources as System RAM.
>
> Consequently, memremap() can return an invalid direct-map address.
>
> Introduce a dedicated RequestFlags type using impl_flags! that only
> allows IORESOURCE_MUXED and IORESOURCE_EXCLUSIVE. This prevents
> callers from overriding the resource type at compile time.
>
> Update ExclusiveIoMem::ioremap() to request the region without
> additional flags, since the resource type is inherited from the
> parent.
>
> Fixes: 493fc33ec252 ("rust: io: add resource abstraction")
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>

That's nice, and actually I think we can use this as a base to further
split `Flags` into its constituents. I might submit a few patches on top
of this one.

One nit below.

> diff --git a/rust/kernel/io/resource.rs b/rust/kernel/io/resource.rs
> index 29771355cfce..eddb6ad2c80c 100644
> --- a/rust/kernel/io/resource.rs
> +++ b/rust/kernel/io/resource.rs
> @@ -98,12 +98,14 @@ impl Resource {
>      /// Exclusive access will be given and the region will be marked as =
busy.
>      /// Further calls to [`Self::request_region`] will return [`None`] i=
f
>      /// the region, or a part of it, is already in use.
> +    ///
> +    /// The resource type is inherited from the parent.
>      pub fn request_region(
>          &self,
>          start: PhysAddr,
>          size: ResourceSize,
>          name: CString,
> -        flags: Flags,
> +        flags: RequestFlags,
>      ) -> Option<Region> {
>          // SAFETY:
>          // - Safe as per the invariant of `Resource`.
> @@ -176,6 +178,22 @@ unsafe impl Send for Resource {}
>  // to which are safe to be used from any thread.
>  unsafe impl Sync for Resource {}
> =20
> +crate::impl_flags!(
> +    /// Flags for requesting a resource region.
> +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> +    pub struct RequestFlags(u32);
> +
> +    /// Modifiers for requesting a resource region.
> +    #[derive(Debug, Clone, Copy, PartialEq, Eq)]
> +    pub enum RequestFlag {
> +        /// Resource is software muxed.
> +        Muxed =3D bindings::IORESOURCE_MUXED,
> +
> +        /// Resource is exclusive.

Let's copy the C comment verbatim ("Userland may not map this
resource"), because the comment for `request_region` says "Exclusive
access will be given" so this is quite ambiguous.
