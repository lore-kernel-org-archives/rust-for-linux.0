Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746198;
	b=d/7lypSTLw5JLsXqYx0pfMAy3+bvv+u1SgfvTLNb28MgLqb+Yog5YIMFJ6usDcyovHUe
	 1s3s/ModggeO86sCIHw7wEmnuzRt+XVu5l9V7FxMO/c+W4cABeMaBopHJjjVuCriXYpBd
	 PDGXXXO64juk9ZrZDElNvW+SUhiFLxojQe4n5unOJkdlDir3H1tkYRK6zxyvj0eDbgWcH
	 QFusd0+9t8ohFgKB6Q5DvJQfYKopsBCS3yDXw6DZ1eBkAvlu0+F3ItGiVeVOb2t8S4GFA
	 o+kK/IWWD1prIVAooMd8RHVo0G92kvIeZ0gAfJly/ZIJShkVJ/v4okOtdQIMX0hbFXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746198;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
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
	bh=6RetlM6vglHZnDyxUNdJsI2cvI0ldqlQrqzvj69/uOI=;
	b=Agi55f/FyzEzTjCejf/4yFDDMsbBZ72QJ0YcI20d/yU6qVLvSgxOyb9opgYbhXVIFVcT
	 389LmtdqsHBtEewAqPcdcTKOMtInyUy5/RzpRTZw5uLgc0oL0bToxK/x+zBGLTDj1ft1r
	 e2VLIj4D0PRQVFDX47/+4OBE5u2sg9qKkliZIHpzaNckGdkoDk0yxiEoMogfhbjaBBTwX
	 5ywDjRJLS9kQlG+RZznA+yO5VMzyJGZJgCcw5S9A2nq18OfTYdCGTG7fnFMOcNpI4/azG
	 dg2O8y2I/TLcrdgpPbhHNP0AHTDT4HAGKH1YHaZblRREQUwXrCee0C0cdDG5D8/bUSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Cl0II0vA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.132
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021132.outbound.protection.outlook.com [52.101.95.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66261606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66261606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=Cl0II0vA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NOQZ4H0rkrILZU6UiatPBi76C00m/m+IVukhYNVYEa97nNGgjCtlJZbt8MVLl7sV3qPoC76j3Blhso1P9E1no8e7NEOaS9GojaQXAc476AVddI0CvObV1eoIU5IY+Xiyu8b5bTrE+8eBFJO+yeGP2dGQrZfJWSdG52atV9QXf9fcivdmuAw6YWfIyeWdxOnYcnkqkp5wFz8iHqoXNI8FaihMfa9mbysOwWXHhdBAyWstauB4mgZehLOPpUvbGp76gPVXjX8gWU71iB6PPaTBPsBGHjy70vXA0Rpk1nZbEUYj+NlYPOxsA+oOGeePghToHL2JfS/v2b7Zs/sr95fG9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6RetlM6vglHZnDyxUNdJsI2cvI0ldqlQrqzvj69/uOI=;
 b=XseHepYlKznwhpcQLd42pQgJpfCyNH7TWrssW0KQtJjSKiqDh8iFZMqAl0z+F2eQhwaT9KOZeHLO0Shv2mR1O+Z4j8nBhDXfKAbg8SR3mNt3eYwRfUzyhQFDBENW6i1pxD6V5JfJ7aoryZ/KZrCLi48vKOZHdIkKfMKcrBjtDRSZwx5r3BqkGSMz+8wtexh1UIK3swhQ1AILy6AstYwFK0HTVSwiXzdoSRocWU57dTKT/Yp2VLhcAvDupDN0ttGxqyZkCn5wc+QEHIwhG4K5B3ldgwdeh9gt1q98ZMDPfC/tleEZHlCMtWOMpk9MEjxtfN2rQxFSojwwGxw6ofOVrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6RetlM6vglHZnDyxUNdJsI2cvI0ldqlQrqzvj69/uOI=;
 b=Cl0II0vAc1T3NGE0RtetisxjtC1PchmEc6WNhAUtUU4RdmfRwtq3+VBVLv0Hi/zVPXQNXn2sYI88d7/46c/MdC/3gvEkYQ8JBtdUZknkeANQTMbg+jRxEL1PUXQPb29NBU3FzNaPbZua9NEu6MVAnY1A99JJDQlFXryvujTX1pQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWXP265MB2440.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:9d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:09:52 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 16:09:52 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 16:09:51 +0000
Message-Id: <DNFHD9IY0QP6.2CLIJEEDRZKFJ@garyguo.net>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <lossin@kernel.org>,
 <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v3 1/2] rust: bug: make warn_flags! take a once flag
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <aliceryhl@google.com>,
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261204231941.2321126-1-tomo@flapping.org>
 <20261204231941.2321126-2-tomo@flapping.org>
In-Reply-To: <20261204231941.2321126-2-tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0654.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWXP265MB2440:EE_
X-MS-Office365-Filtering-Correlation-Id: 29b2c887-e97b-4430-56b4-08df5545b12c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10070799003|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261026140227099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	d3NOxJANzJT6drPx3u69w/vp/8bsW3mI9kmccgIUJjGMrO32T7Sz5GNITZHKKLOeOZ661O1O2pwmIsH0YeUrFfQWYOaxAwnAufVtat/v7pnR0jbakyoCVrN5zj8YRBPkXHS7QukNYNWWOUCbsQbgpC2UObE6y2hKkUQMIZUC1eHnq/KQr0bVCFGqvVTUDCd9RF9D47nZPSqRUINxaWdPf3Mv77xae+TsRM9SQvllcqahfkoqWX+St+QJlGoKDM/UPZmBQs97hEV+s8OU+wovu8g8WcCbPishoBAGulZp+dCfuv0UcR8GvkCreQIC2extDy5AhhX9QYUN3UiT7+5l8EJb/Yi0RqZDurwx8oS2AIyXQ3UkEVHwTvVh6trD4dYJXeS8n+vI+5ydHugLLHumzIZG8Pc4bpF/w9zd3DheTLgpHOA7wV5Frta9CgDNySCnPaxSgP62xAxQkovoBXgwZ+kF6LI9StfSNWPFj6TxkFUF0P1aHAP004AupAF2oNQW94SSQlwEGG1ykUkUWp4Hi7vyuGSXFJznQ2VhQin95Ll4uuL2+e30yftqknkboiYhqkv1WWAVsgyl6xW/IoJxCtEeLX5Zsjb214kWkUJN714ar8bh+jPmlUOx0JZWVDtAkyruU4/cA+b8uBiu6V5UU40aegkMTUBRucSXKnuNqnI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10070799003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026140227099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MjRWZG05dExkVHhDWVhtd21oRGZLSG5JM2l6UlNDUGNPWkxWYlNyZEtSUEps?=
 =?utf-8?B?cHlIaTZUUDhHbVpKWW1vQ0ZsNlNkVkNSQW5pMkQvUEJFbHNUTDQ4STRTK2l2?=
 =?utf-8?B?bVBFQWhzWEZZeVpKNUgrWm9Td3BvMCtRNkVMYkN3NFRJUjBlNFdBUG1vUFZ0?=
 =?utf-8?B?bExVc0RNZm40bUFyc3YvVkhvWmJHZi9acHhnankzbjdTTzJpVnF3alZGL2s4?=
 =?utf-8?B?TXlMUDNIcEJPSmtBUDBIcUJ5KzdqaitYS2V4NlVWcGNkNGhkMG1ES2p3MHVk?=
 =?utf-8?B?TXVwR3p4aTVxM0grRmswWE5RUmhQZE1qOGJsU0FnREFOaHppWEtKVlh5Z2s3?=
 =?utf-8?B?L0VJMHpJcEd6N1pENU5DcDMrN1A3aU5mVStjUjEwalM0SE5UUWhMSU1OVjlv?=
 =?utf-8?B?bHVaSHhYQ0tKRG9ZRDhRUUFkYjJOU1Q3WEE2SEZ4NUc0NGhpQ0VGYkVqWk4y?=
 =?utf-8?B?OUExWTdPeDdseWxuRjh2QSt5Y2s1d0FuTWxCRWthMkozK1ZFYTZEbWtMdVhH?=
 =?utf-8?B?amtaWGpZV0RxOEduRUhtc2VuekdtQitqZExkRHZuMlpMVGVOQWpGMzEzMjRM?=
 =?utf-8?B?VEVDNXA5U29heU5ZcVR4STY2QlFQNjFIR0lUN0l3L0UwY3YreGVsUzZHU05P?=
 =?utf-8?B?cGZvN2dYSjdpN21UTytVZ3FzQW1FTjRSYlExcVV3N0RhelY1UkdxRXk0TGZZ?=
 =?utf-8?B?Z29SRGhLSm1TSXl0eXFYMWlnVUJ4WThoVTZOUjBSMUFlM3BVdmJSeFJzVGNs?=
 =?utf-8?B?a0JPMHJXQ2pMajFoUjVsM1B4M3ZaZ0hwSGRucS9TWjE2eDNyMHltcDlSTmhT?=
 =?utf-8?B?OVNHOEVlaGZuRHdTNmpiR2FlT3U0Um82N0VvVDRsRzkrTWMzQTlrbXdsbGFW?=
 =?utf-8?B?VVF5V0cxR1M2V3lsNDdBaldKYUhuWEd3QVVyampXRzhkUkU3U2JpaUc2bHRB?=
 =?utf-8?B?S3hQYm5KVjFEK3hzZHRCUitRczM0bXcxUi9lT21qalBlQlVSSTh2NVRiZzdT?=
 =?utf-8?B?Qjg2eTkrdWJpVUkvWUNuc2dmU1FBdVNMZjA1bWEvL1lvM3E3d29GbnUzcUw3?=
 =?utf-8?B?VDd5YTltOTFXUWZ6NUs5ajlTbjAyS0JTdENvem5PTnpXek1sMk1IR211ODhC?=
 =?utf-8?B?VlB1YW1GaHJNUGdMMEx5bmprNHdES1ROV2Q3S1ZMcXN3Njg0Rk40R3AzeWN2?=
 =?utf-8?B?cUs3czFCUUhIdUREdUhPYXNtSzh5YTlma3RFc0FZNk9JM3QwUi9Ma1hHVGkz?=
 =?utf-8?B?RUZ1VEdTSXlBYXpveVlORzVnTEtVQ1NNMGpqWituNDZUQ29MODBBWk5BajA1?=
 =?utf-8?B?T0psaHpmWHY1aEVlZ0I0UTRhN1lHZmwxYkFsMWtMMnJnVWpQWDV1NzZIOUxN?=
 =?utf-8?B?aU5tSWRNS29zNGtLbW5NVy9yYlA3S3NITnRqN1VJcGpHVFRoVEIzaWhGZTUw?=
 =?utf-8?B?TDFweG5KTTRVY25uMEZKbmkxdHVlSDd2SS80QzRNT24wemtCYVpEZEV3eWpw?=
 =?utf-8?B?RUwySGk0OVp3ajl3UXJVOU44aDlXTEREQ0xEazBUOHhBR2I0dzhqWWwxSkMy?=
 =?utf-8?B?UzVVREZyQ2hYaDlCeTVsejVBa1Y5dkY0QW1BUUtYTFdVK2lRWUNqQXpNQTUw?=
 =?utf-8?B?TDVIVmppSmdXWWtKcXdqdEc2QlA1Z3N6NkFFcFUybU1MZWNUOHltcjlETkM0?=
 =?utf-8?B?TkQ3eFd0VWNCQkQ2V051V3hsblVidk1udThmQTJKUlh4NEttWTRIR2ZVamFK?=
 =?utf-8?B?dGowQ2I0dThrdU9QZ3NSWk8xSG5ySjg3WVg4czBYZzliNnFjZ1k5YlBwS3Y4?=
 =?utf-8?B?NnBiaFZyQkNUTWRLdk1uUHF5T21WSm5mSEFtdGtHYzY5czdsWk5FWlFxdGtv?=
 =?utf-8?B?VFFhaHpsZEJLMVgrNW9XTHR3QXFkZzFSS0Z6d3ZPekMwT25yWmVDQUJ6NmFL?=
 =?utf-8?B?VHFtR3p1eFVtMkZhSGI2Q0ZsTC9zcUlLN21LL2RreXUva2JDeEh6UzcwL3NS?=
 =?utf-8?B?N0ZOZEMvYXVNTVd6MnVzcG90WHNYWEZpSUJKdTRWM29UZDNPMzY4R2lraWow?=
 =?utf-8?B?NGdSRlZJVDlWQjR6WlVLOFJuZEVKWEV6TkQ2UW9ybHY2Njh3QWdzL2R2WmQr?=
 =?utf-8?B?QjVqeFVKeDVPVVVBM2xyYUFQLzVlRE1sOUErMEJyYlRoY2FCZGxWK3ZJMjIz?=
 =?utf-8?B?bXZvNVlTcW9pQ1FFTWIxR2JTYTd2Q2QwYytSbCtvYi9NMS9WY0FuNW14c0tB?=
 =?utf-8?B?OVhyVCttcTBzL0k5YjJoNk53czdSR3hCM1dKbGVxNkdkTUJoNk54QW5mN00y?=
 =?utf-8?B?Rlk3THBqaEJMS3AyNGZKeDhxcy9OeDlUUGUzY0tzaUM5M09rNW9ZZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b2c887-e97b-4430-56b4-08df5545b12c
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:09:52.5657
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mgHjPZatcsG/MY4CyvVMN8b5gNpRgYi1H3YOvMgdChmhHbNufZA43pmq2sbs3pr6/j/qEXdzjjIup/f41a6zEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB2440

On Fri Dec 4, 2026 at 11:19 PM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>=20
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>=20
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
>=20
> - When warn_flags! uses the bug table, set BUGFLAG_ONCE in the bug
>   entry. warn_bugflags(), which replaces bugflag_taint(), builds the
>   flags.
>=20
> - Otherwise (UML, ARM and LoongArch), use do_once_lite!. A
>   WARN_ON_ONCE() C helper does not work. The helper would have only one
>   once state, and all Rust callers would share it. After one Rust caller
>   warns, no other Rust caller would warn.
>=20
> warn_on! passes false, so its behavior does not change.
>=20
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/bug.rs | 51 ++++++++++++++++++++++++++++++----------------
>  1 file changed, 33 insertions(+), 18 deletions(-)

