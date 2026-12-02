Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204678;
	b=1dhDio9I1vPr8a1uCbAjfaZpS+s6FoQ50bcBsTma2QpjHg7H6YtjFYK+rPpU/bxA6QA3
	 wMB85CjkR0GxzWpW8r10/kiut4zqQ7LmVFhMeDEQAl6hpTZtvaUe6kYVr3t1RTKTUWWHY
	 +0meHX53pQkHC3dX6VtCGyFgTk9y4MfmqaSSOQQA4GDntsbpukK+6uP+1m3a8Opuc0ZDe
	 ybJuIK87otBxponY9LIYJF2rLJOlDvnteBAQrn8tZthdqthMDeC87tAA+Uxu8wtDxTlFI
	 FeeYl7YyXZQlRPn8GGOlJmVE4E9g8eXkfltJf+N7w9qCdul+UpZAp05T+i36yShQeAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204678;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=CFV1bF1EQ4yfaGGDBxSNS5i51qDCJELYQLO/QRMQ0KQ=;
	b=bYC1iUAxYaj1fbJ7uHrOdMykw98LWzz64BQkmSbynXtDEwCLUcZfjYvoZcLqgUOFLQQD
	 UhSQBbjKr60pxKfbzYxjbyw4uSwNxzVSRljZEx7zXLwMvxbgSkvo43KtIzrW5i2Fle5EE
	 8TF0zpz2U2ryAWY94wevkWXvSwgz3O7AQnx/tfn2CMPkhIVQMgK0PZOV1fXALYLnnEDNx
	 iGuVBdBO9sBguyKXfYgzsxbjAgQj4soQbf0Fr2QeLsS5ljj0Kz1/CnItermk3tWRBEoRj
	 +y9mwvfeXe3R/O1a536g+CfdX5Bi48TxqDShFdOpmh1kSwrmbzP6nQ5eWiaGj+s9E0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C0TGsKs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011065.outbound.protection.outlook.com [40.93.194.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB3A606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 09:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=C0TGsKs4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I4FGfMXK80dYLTCeZdF+h70VT76rSZEyr6cpJd/k8UwYK0ldZdrqWkO5Z4cq+VLS2/kKyHHTVgwg+Ua3mRbg9o7mYSZawlsAC4rHfu/nyBGyCaCsAa792jRMKiIgSZmbJwfJa13v1dCu9AalhW6wFRUePk/uLWqaP01kXuVAPDg9UDIDu+oZrG1JvnK1MGKl4x+1FV68VxYXez2RjAgHPPMZ7ewfWZ1jBz0N4lOriCUa26qGzR1+Cj5uawPnGEGPceS/g1yAw13XTci7lkY/A6pH4Hhc+2hBl7TmEcmM7c4WGxC9bRxFPvwB/Bu+rNvppZPCWNTZo+AQf4IFpttuPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CFV1bF1EQ4yfaGGDBxSNS5i51qDCJELYQLO/QRMQ0KQ=;
 b=j2cXHPXFzA918vY6uyIe4uDP6hQhEBiQJUz6R4wSu+WPcRA26g2MWBGUX2kLiRQwdPgbco6HCqRJmNZlR6ttXidlTTf1sd71Nsah0XA/bATYPCRSNg7neHqrjKJVnXxFPzePjdum9JptUsmJQ5Cg1gR0MlALGK0TK1AX02W/Ztr7p/aUNyrBVKPoqbapIcr+A0JhSA3yEyxepcQiRTwunt/tEoqNzOkVHBs2WC4v6B7tCIQXS18ZzoNVaHzwUTgcbKeeTT9at8b2P+fJSlOERNsGkrxQL6NN2NaS0MNQXyusHw8LUfaX65uBk9/d29L12EF0H3hBirM3nErEyKJZOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CFV1bF1EQ4yfaGGDBxSNS5i51qDCJELYQLO/QRMQ0KQ=;
 b=C0TGsKs4x29BYl3FDITs6+w/cBLjANk0cme8psF0/nPxV6gbdIyfnwOBzK+xF3TSARbiOoRljgJD3MRBoin964O7eWnR/JsCGL34NL8VrJEmRp67EskSvs+nrCT+WgeG8JtD5GSwSiBO2H6+g9FmUAAaVM4XAWoPDSCRI+/CZP3lHvBxv3TiwlSeKLuI6mRsAenYbC37944K6MRphH/A4FMX0ilQ72zfl83MMCDA2kzPMTd9qj9evWzIUCjWBRiNtOezY5NYUNl97FuKDlqKcIijRpLmDpS+Q9fepYgiMxVw1h2N6ullcposJXa4zpQ5rBMp+eh31S7mlnSDBIlVAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22)
 by DS7PR12MB6336.namprd12.prod.outlook.com (2603:10b6:8:93::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 09:44:27 +0000
Received: from SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11]) by SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:44:27 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 18:44:24 +0900
Message-Id: <DNA5EVEDY8IW.BGZ0ZA19MSJV@nvidia.com>
To: "Boming Kong" <michaelkongboming@gmail.com>
Cc: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>,
 <rust-for-linux@vger.kernel.org>, "Yury Norov" <yury.norov@gmail.com>,
 "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <driver-core@lists.linux.dev>
Subject: Re: [RFC PATCH 0/2] rust: Add compile-time overlap checking for
 bitfield! and register!
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
 <CANiq72nDMi8K6cMww6kGx=jOQy5DsMU0cQUZna41yOcZjZKPMA@mail.gmail.com>
 <DNA14YJRDLGO.246ZA6IZKS1M7@nvidia.com>
 <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
In-Reply-To: <CAPmuOwA_6ay+VjV=QeQ3S=zb5bHX+cr+K8nxGCJYb=aapjo89Q@mail.gmail.com>
X-ClientProxiedBy: TYCP286CA0039.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::13) To SN7PR12MB6862.namprd12.prod.outlook.com
 (2603:10b6:806:265::22)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB6862:EE_|DS7PR12MB6336:EE_
X-MS-Office365-Filtering-Correlation-Id: 8fe5ddb7-f63f-48de-f5d5-08df5058db26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|366016|376014|7416014|23010399003|4143699003|18002099003|22082099003|56012099006|261102123227099003|11063799006|5023799004|10067099003|261022075727099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	1Nyworyb4frgWaUJ5QHd56vFc6yF3sjwUgD3vUkcJaGAZRESkdumHA4ojODmkHFS12nbA70dlbK4vAb6N3q6YuuqtcySqYtQx/IMVJpPEqWXwr9qYPNNPaRPlEjI/AYCCVbteWHg6DAchAYNnDlgwo4huVmohNCnNeMEv9aYMOOeIjXqiEN5RiBwyvJejEmIiGCPLuiICiET6Egui4LzEhwuFkyQbFabZ1brHNLWdHNCd2iUQBKxueJwkw6zhVHWie0NCDxhtKqFL0dk5kjJ91TWjBzOYlV1B5e5cwIVIAJt9kqAhVZ4kX5DVYfIoJQ4HOyiexqojV4elnjjIesJMbJ+uwJ2aOVzxyh0jxdKfPLzYHUc73IIf11DgkeYFRaeFyPnxKyZnxgl5ou33FiYgoPzDRDSbyAZazvrPOPDsn7HREK8HEwQkj7nZWenNseV6iWRT50TyOlbrJK/4g/Zi7t7nCnEN24SXlFjyh2QilIEcpjWqSppf+H+/yNZiQKPFIjPO1mioSB0qb0BYStp8uiDnH5oxHE7Ckp4BE5Agso423fFqxSptJ95e2ik9p+tNgXIzOYBY7NtCEvrwtqTswcrqQbTA7VFhGyC80W/m0aU1gaZFRLoHIlQvBLC/2slYOqnH9r5m8X3SZepovG1/FlpvEncLJrFKEsg84aYfBQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB6862.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(366016)(376014)(7416014)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(11063799006)(5023799004)(10067099003)(261022075727099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R1dsZEVMUERJbkdMcjhzS0J4M25QRThQTkhpVk9GajU1MmVnZTFuL1p4a1Nx?=
 =?utf-8?B?WWZ2Zzd4ank5Vlp4ZGdJWkk5a05xOVRFdnAyaHpGbXNjQzUranFOTE9JNncv?=
 =?utf-8?B?eXhMZ2NRdGs0MUNZY0IvVEwwN0pXYjRWNmo2QzIrNDd2ZjhrM3luc1l6dmdX?=
 =?utf-8?B?TGV3UkUxd1p1WGVWMkpjc3dLK0w0UjBJS2pla2NJRHc4cmJrL0lqOW5iYkVz?=
 =?utf-8?B?ZzIzaVNkVDV3RHllTldmekpudmtwcXlPbFJ4QWVvZWNadVl5Y0JUOTNEL0Zo?=
 =?utf-8?B?dEk0Y2Y1LzRKN0xaV2tCSk5MdSt3aEQ3dk9QRlRHcDl6MDhLcHhyWnZOZTNC?=
 =?utf-8?B?OFRiQUt4TlM2N0FsQUVFeWgvTWVoSGNUZ2pGZFNBVjk2a1FvakpxdGdpZVVt?=
 =?utf-8?B?eEZ5NTVhbVNiTjZrUTltd2JVLzhHcVFzaFlUQk5nWEdZVDIxSXNHTStLVkFX?=
 =?utf-8?B?UG1vbTZ2TW9KdHpGT0QyL1piazFjRlNMOE9pbTBFRjZOS1VKbnRnSTRYMWQx?=
 =?utf-8?B?cFdrSFFnWWdra0R3OVNQRjNzR1NkWGZBVzZVSUFnRzYySm8zUW4vcUxucWsx?=
 =?utf-8?B?c1dMYkk2KzdxODZoVFZ5MlpWeTh2OERvVWdlb1NwOU5FZUxWZ2tWWUZGUWh4?=
 =?utf-8?B?SVBMT2V2MWh4dWJmM0cwYlJhZ0FJdnkwNVVKZlVQem1mYUhWQTE2M2I1aTRl?=
 =?utf-8?B?MHgyeVJyOVpjSm5SejNQL2k0MHpOeWhWZjhJWjFzZzJHOU9jTEczRU5uL1Z5?=
 =?utf-8?B?dEQxTzBRSC9LWnVwdlBFZ3o0ZnJwUzRIZFJGOVE3bkY0bXNXMnVhcVQvUnVL?=
 =?utf-8?B?alRTMFZ2TlZKT0lqMVVleVowdDVnKzNtOGJ1eGlvTmpWeFpaZUR5YkZlZ04w?=
 =?utf-8?B?NXUyRFhRdjNTMHMwOTJkdW5BdlovNWVjcU8wSWhOaHpTZEh4OGY4UmU1ZlV5?=
 =?utf-8?B?a2FxaFpZQjFNN3FGdThhblVqRTByL2hsbDJsZVZpL1cwbkQrQ3pXSEZMMzRB?=
 =?utf-8?B?M253cjBzNkJON2djRG1oYVl6dTlWVVRTS0gydGFmTVl3QUhRVXRWYytaclhB?=
 =?utf-8?B?cHpJd3d5cGhTcmpxV1ROM2RENWk2V2hWbm55MXN0ckZObk5XTUtPT0t3dnFD?=
 =?utf-8?B?YzJndVhYSEZZV3hkbHBjMWMxcktlRE9CN0R2VGNlMmVhZjN4bXIwSjd5N0Zu?=
 =?utf-8?B?VzZyS3RwNHZheTBPSlJScm1zMXZoR0NnQ01Fa1FheXNhSWFLc0NlaE8rSWo3?=
 =?utf-8?B?bTA2WUI0Y2Q1aUtUWlFZM0xWVzFFbVpDbFhQMS9NcGwvL3RoaitnU3krK1FR?=
 =?utf-8?B?VFBiTzIvM1h6MDNEN1hzTTI3VEsveTAyRFhyTGp0MkVnckFXSkMxaUZKaGdt?=
 =?utf-8?B?VHg1RnBLbHdTU3lNYUd2UThJQlZNZE1JbFZMZEZFRlZISFl6VWo3RS80eU8v?=
 =?utf-8?B?a3dWUGRDcWdoQW5ZU3oyZlFUNjNpTHdONGRnWGh3NHpmUVJrZ3VPSURCYmZa?=
 =?utf-8?B?VWxaNStEWVZkTHpYcFp2MERHNXVpMCs2dUcyc0pLbjBNbXYrVGtyNWJHZDI2?=
 =?utf-8?B?WkRHekcwU2xpaWYrdFpUbjdJdjF1ZzNLc24wcnFXOFA1eHptc3ExTnpwdFJy?=
 =?utf-8?B?TWVuVGpKUUoxem1vWjI4dXpnL2ZoQzVDcDJPelBhdnFRLzZEcXpORGtteGdD?=
 =?utf-8?B?VUovdHFTNk9WRGZCalJzbkJqYkV1dXd2YlZhRE1WSDZGa3B0RGNXdEJwZzA4?=
 =?utf-8?B?c0ZmaHcvdVBCZnczc1pyeUJ4R0FTdnE1UTVkZW1ON0ozQ3VTdmtoRXlxOEd5?=
 =?utf-8?B?b1dUenVOL2V1cWJ1N011cS9URGZwc3hUNnFFRG85NWNBc1gvdGpVcEJOM21k?=
 =?utf-8?B?VlhObmVKVGo4dmMvYVJ4L1J3NFdMVUpZMGt6ank5ekVPbW1FcHoxL1prZEhK?=
 =?utf-8?B?NWZKcUN6eXVId1MxZkxpOGs2ekYveUQ1QjNtcmR4SGM0MkxsV1RpNnR5K3B4?=
 =?utf-8?B?NnBObVVKWFI2TjVUdlo1ZVhrSkpWaWI4V2h5SkNQNmZUek1wNmhuMmRBWkNZ?=
 =?utf-8?B?MVNwbkdLYmx1SS93bEVIV3FXcXM5MHh6b3JCZE1pRjRINTZXMEcybUxYSXFo?=
 =?utf-8?B?dDVBWmpDSmtuZzlxb2dla2s0UUZnd0dLMzBpVFM2VW4vbVdaQ3cweDRuK25J?=
 =?utf-8?B?QUJyVHYrYTVyR1dWZEJDcHJZUG1aaXlBVzc3a0MrMDJ3dTQ1Z2xqUlB4UFpN?=
 =?utf-8?B?VTM0Ulo3RzFiZnlnbWxpaXZob2ZVZ3ZlTVBTWCtJdFFnNnpZU2ttY1hYSHFh?=
 =?utf-8?B?Q2paWExVTDBMTkIxWi9IQXFKRTkxZGtEMEJ6QVpZcWJ4dVphd0gzQ0tYOTln?=
 =?utf-8?Q?tRjtYb3wo/TepKCwDfWuJZNXkpEgBXOwCh07Uu2U76XcN?=
X-MS-Exchange-AntiSpam-MessageData-1: 3Mb0g/H3Zcrdjg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8fe5ddb7-f63f-48de-f5d5-08df5058db26
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6862.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:44:27.5202
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aPWYQ2SfI8bUXi1CVdVF9AmNa0n+sucoCP4J8gZx4xyH4JRcdwBt4dPwh+e2bfRStTC8Se30lkfr5AvvNXpynA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6336

On Wed Dec 2, 2026 at 4:33 PM JST, Boming Kong wrote:
>> Boming, do you think you could produce a v2 that does this,
>> and turn the overlap check on by default after updating the couple of
>> bitfields that need an exception?
>
> Hi Alexandre,
>
> Sure, I can do that.
>
> The syntax off top of my head would looks like this:
>
> #[overlapping]
> 53:8    table_frame_sys =3D> Pfn;
> #[overlapping]
> 32:8    table_frame_vid =3D> Pfn;
>
> where table_frame_sys and table_frame_vid would escape checks.

That's the idea yes, although maybe only the second field needs to be
tagged in that case.

I'm not sure if declarative macros allow that syntax easily, but if they
do then it would be perfect.

Thanks!
