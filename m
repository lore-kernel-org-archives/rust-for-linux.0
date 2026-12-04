Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409981;
	b=v4Sqz30E36kC39dsk97JOx/g/1b91DiQtWWKhjwDBUuQTNJU7m8/0D4xxXWuyPom8OKi
	 RL+/7xAPf+0vk9dG9rqToLZjclRz0xdeh1zJwgrK3roMUvNH0gp+HaFzDFP4Pmz+3s12e
	 juCsMm87i1GRSFwHfeukaGILTLjbhGiOmMhRIyx6S2GmiG66iN8QlJ7Wt4URzPwcx2zn+
	 XxvYQx8Gr/Tft7C1VHa5Gm9RBHX0xFGV5yRz8BfPiJ8lo8+CjDg5PQ1Oa+0Q7vxgZmBiO
	 6YXTdL1qTfxLt2byEiQU7l0hkp15wz+D9wNT5FjnKFHsrn1v/0P27cAhkfn98viqChA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=1aG/sAk5G+mhFEBMW7MbdMlaIebvaKmop7R8eMNIbxs=;
	b=LarkOyIqn537dkIvNm6ey/zbvNCZzEu6Z0iAGa7WegMzlN0Wd95fmTqRn64hLgukXNSC
	 XeHST65jYo5XUOhunokjae/pxuNZ2GAY0nMY/tHwoTHNaf6SNRJUbSkOa+TPAhe5GSF7o
	 8IaP8jZdrQl05aE6ParbCNgazTefie5+V0yADNhQUetZZwC4FaoYrJrQWzvdvXMy/h+vL
	 D/m5JlgUTpsu9BnnDZR6i1NjoOEII8E14ld3T391qdM9tuGDSP/vsmycLF5kkDAyLd3R1
	 vtJvqwnYyAM28vCTgISAW/NvlYpjPPtCO/BbgvAfEFZXKYGTHPbPm2zVani7b14dxSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=owmKTnk9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.83
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022083.outbound.protection.outlook.com [52.101.101.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9517606A322
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 18:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9517606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=owmKTnk9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ygnYUdeMriMHjguz3iYM3RZ3I0SeqRK/jHcT4LRz1cxTMUayEUgbOJ4/jn+6687DOFm7qXT+YaQciCdEgVZuDwBhxtL1LYqPPRS2gKRq7c5WrtH2OtZZuomsFteRYr8CYhLFaFq+fyGuPJP7J8cgYWc236AtzvAGbcLvgJd1T9fSs+aAxhBB1K+eW29r8tq0/WZojz8vUDjliWNEq9NZGAdz9DhE6E9T69IcMhJo+qnF6o3p4KrpYqywgKid2VRFfngPscS5RkU6vFVS7W3s7NuuHG8jkBw/9RYrnFRy6J9dihDNo3zH/4b6nQcaF4BirkQH+qusmhRtJg0lO9aoLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1aG/sAk5G+mhFEBMW7MbdMlaIebvaKmop7R8eMNIbxs=;
 b=IHjbYZZVdtiJuKX7nSRzqcn9GRxvB5P7HXJKtyj4Tm33nkktxi99rgcmkXPYEIU501+ephEo1ep5MjNN9fJjjenansA/xDRSi+mN3HneVpeW/8kqOvK9uU3pSajmiV87fmGgEzPm7V3GywRgpUq1Gcyoc8SLhSbbuBnSk4ek9XzBuMLnqUwqd22Q2GZa1nK8WzAAf2Bolc770O2IdlGSCx3hTSOk/iBTB4MSLUEweORjWlNanf5sEM+AP6SvWvedxvQxfX9Bw2p1/TaPReqAcOxkEdd3d761S6u4vSZPXw2XqwaIh3Gijf+iWwZwbxjnK//gaQBEEyEhuG0fNT1aEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1aG/sAk5G+mhFEBMW7MbdMlaIebvaKmop7R8eMNIbxs=;
 b=owmKTnk9Z7BWvmM2SY4SpeqgLaQTVw/KS4b7YtMqLLAkHuDBuCMrH3V08ulqMKZoCriTBZTd2KK+NmbS8gW3Fl0XfzxQCvl1EAEHxxoPEXM60XvHkeTULjL2Mv2DrONq0T+mEadS29OV3zGzNIDF4W3zntu1El4KkgCq6/d553E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB5987.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1d0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:46:16 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:46:16 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:46:15 +0000
Message-Id: <DNC66TX6T2HZ.12N4Y87NWB9UA@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <aliceryhl@google.com>,
 <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <lossin@kernel.org>,
 <mbkchelofficialdev@gmail.com>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v2 1/2] rust: bug: make warn_flags! take a once flag
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261202010150.1202355-1-tomo@flapping.org>
 <20261202010150.1202355-2-tomo@flapping.org>
In-Reply-To: <20261202010150.1202355-2-tomo@flapping.org>
X-ClientProxiedBy: LO4P265CA0285.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:38f::19) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB5987:EE_
X-MS-Office365-Filtering-Correlation-Id: 868debd8-2778-408e-4076-08df5236e0b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|10070799003|376014|1800799024|23010399003|366016|5023799004|4143699003|6133799003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261009221727099003|18002099003|22082099003|56012099006|261028144727099003|261102130727099003|10067099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	xfiVmP2a/nVl44c2VDaDFuvtFvtZLakEwcjPFcf+XsjThA6tdGTq01O9Jkhp3dJTvtB1Uxah0gyIXFSF8afXszPVsq4O9ytlszqX0fn+kaL8EZ6cLgXR8+yu+CPREshUbFiFyvqivszdLF7TMyONfODZe+VizzTQhuqF4275bRrthpsG72hTaBVLscttWJL+dedRceXYe4P9J7HM6yyvVCBidDdsSCGrV0CofYGRYQKmh93P/QIXEuozMfxDAJtizE3ZBl2I9YY0sRqyOdJVHCKKj4XS1qCp52PRsrDNQAoiN6EEAXS+hnU4ionV4zmKM0H2u1Il+uR7Yg53/ykX697mnPAkVCwGlsbwIrNSP0xUXrl1IVOayllvNf8eJ2c09WjtfXzlxDBfiqHwwHnNjrJ2DAug4ZUuvMzIfduS/TVhZUX/3rpDVBGCxVYx9QnJml/6Nh0FlC7t5MC0RH0vZL8vcupvDCuCpI697awTXI+OM0LfupvNgO61AwOPTT/lYO+/3B7Y/IEbn10svlQB+AWobIhISnh1oIwBfF6H1p8Jkt8YB2Ee3kZCFOwBG4EVb1nysBv8xi05aDucg9BUZHCaMC/QNuykbdEnvknMFzeJ5/1gn8GytmIvoehbanzZ44RCrgRCwnNBrfyoHRq+HzMxDgtKPyaLToN9swH+Dos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(10070799003)(376014)(1800799024)(23010399003)(366016)(5023799004)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009221727099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102130727099003)(10067099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eE4wUDFtTEszeEVGNXovR2p3RUxSMjJISllOdzFsSmhZYmZNY0lna1lWenp6?=
 =?utf-8?B?ZjZ2VUZsbCtIcGpmSmRHbVNJNTZObnNnc0dRZTdPQTkzOTA0QXNsQjQrdlly?=
 =?utf-8?B?YUxteTExOEtvQTNjbm01QlVmKzdGRENpY1I2Skx4NkQrVytrR05wQzlIUW00?=
 =?utf-8?B?eGdrZ1BVOE9KWWRpelBOM2lVMEoyeUF0WG9KdThJU0Z1RFBaYi8vUHF4dVhG?=
 =?utf-8?B?MkQrZmxSQmNMUTRjM3JCT25zWXBqRDBwV1RYdks5bVhiRGxKMWU3Ync4Yzha?=
 =?utf-8?B?UEdQcmo1V1l4cDhpbkpJSCt5QlFUbFBqMXJhRTZ5dnhLQjA5cENmeFFpckVz?=
 =?utf-8?B?QndPZFBsVlhHTFAwSUEyMWMyTkhTYnZVWVlXQ2tnRlF0QjRmakNTckk2YkJp?=
 =?utf-8?B?MU5OY2VkNEtvNXAvTk9GWDNpVEN6QU92QzNucWxrQlZCbWF1NzhsZWllVGpU?=
 =?utf-8?B?Rmt2cWhDeHhYUUQ5K1BnQU4rYUhwUzlTL3Q4cnRadk1IMWVxaWJUT2tWWjFX?=
 =?utf-8?B?VGlManYrdDRkZUJMSWVsK1MzM3ZYTmN5aTBTcEtPNnorTndYcGt0YlA0WTN6?=
 =?utf-8?B?WEJpRXNpSEpLNENON0c0dE5SU0w4bEJBNFZKN0hHR1owQ1lPRVh2NTVTcmYr?=
 =?utf-8?B?anVObE5saGFyZ2ZDQldLdXNwbXBLNW1qV0IvQ0ZiUTNaSk03eW1lMWFPNENQ?=
 =?utf-8?B?ZEF3bW8yZUxQT0dteUZ2cGN5aXF4bFRDTER3NlJvU0FBMncyQThyVHI3VWZv?=
 =?utf-8?B?cUUwT2xBS3FNUFFpYXFGejIrcU5BR2crdWpVbE9QeVQ0Zko0bjNOWWJzMnBU?=
 =?utf-8?B?WURLODVKdTQvaGZ1bW1iNVI3aWpVQ2tld3FNNkQrSXlwMW5LMThtTjIwN2h5?=
 =?utf-8?B?K0FEdkZOK1dtZzYzcTZnZUp0SXJ5UVV4Y3BNaG5FWHRKbzFmdXhGTFNESDFw?=
 =?utf-8?B?NXpTdmtlbDZvNUNuMDkxcXNkQmxXY1Q3VE40SjMzbHBkZTBEeGpaM09zN1pN?=
 =?utf-8?B?UXpiU1d4WTVCMkpHZGM4OUcwS0tzSmRySVhkdkNTVmZ2aUZXMWtZU1dNSTA4?=
 =?utf-8?B?dmVReGh0NS8wOERRc2lkQzFJUmg5V3lManBrL1o4Y1Jqd3lWZ1laS0tjOHJX?=
 =?utf-8?B?MUlhb2JTZ2lJVWk3MHYraHpnemJ2NjR3TFpVcWFFTHByK29idFplZEY2VVBh?=
 =?utf-8?B?cXhJMC8xWU1sYlVKOE1sOFZNSGJhR3h6cWF5Tm5Nci9XamlRSkVTdE9HeXpq?=
 =?utf-8?B?ZkhHV1AxaDhpUEYwcjBBUFAzWlplaHQra2FYVHdoUkpDbUxjY1ZBNXVUMmMw?=
 =?utf-8?B?Z1h1b3BLM2RYdzFPSFJZN3MwZlBwZnUyeTJEZkdvWWEwNHBDOU05eXpvb1cz?=
 =?utf-8?B?SDNnRkErVnlkTm93RjcwbmRIdUFBZTFsb2d0Q3V3TlBEa1FXaDBxUHFxT0Fu?=
 =?utf-8?B?bWU5QjFxNzJlT3pCSDNKSDBNa0pVL0M2eUV0OGZxeDFkekZqSHF5K1N1SW5I?=
 =?utf-8?B?elJYbjVkT1o2c2NzRDFOT29tV3lIUGExR0JPSlNZZGUvNVFVME1xcXVUZDFh?=
 =?utf-8?B?KzU3NTJ6TU9KVytSQ0Z1d0Q2OXJBNWRmZStTc2h5L1VnbGtKaFZ1dys3MDJh?=
 =?utf-8?B?V1NLWkZ1eGthNTl2QUpSNEZYQy9BbnBncmEwWFpSTmhPYzhWNkRPMVM2U1pG?=
 =?utf-8?B?S1NwVkJZaVNYai9JV2VBNWc0djJoRUFwK3Mvb2NDVTRVTkRoc1NUdERjYTJm?=
 =?utf-8?B?RWxiYldEdFg0SkczNDVhSllHUEJmMEMxQXdxWlNKdWNMampuU0NUODBaS1hC?=
 =?utf-8?B?TUtacVMzQUcwelE4RnVUR1NqMEE5NUtFdEFWTjFIWDAzaElWWGgwVytOUGF3?=
 =?utf-8?B?NGU5MUNielg5ZU1BbGFhenFhOXBsMzZIY0EyMlE1S29vYjFKYkdOTjhydUNS?=
 =?utf-8?B?bFVwQXYxMU9WTjFEbmdkdW1VY0x2OXVnTnhqNkc3bE8vNjBBc1k5YTJxQ1lv?=
 =?utf-8?B?N25WZW4yb1ZqZXV4Ry9UNDlITEl5RUd5aG1TdXZ6alVrMVkvYXBpdWVXV1FP?=
 =?utf-8?B?QmZLRG1JS29MdUtrQW5WdVVNTzBJOFRmSENCcXRiVGRhUDRrdXRrNGpqYnR5?=
 =?utf-8?B?Z0x0LzRQVDJKTWs3bEpoVU4vbi9nZklWRVhCbmUxZE5taXgxeXNVRXBETnlG?=
 =?utf-8?B?bTNLb1g4eXRTZ0lnTVhuZ2lGWGdZMFJySkMrWXByVU56ZmVxVzl6T2gyRGtY?=
 =?utf-8?B?TFp3NVloNURGdHUxaHFRTzJTYzRMNUJsd01PZUVvTzJUcTNZeDMxYzVvU0c4?=
 =?utf-8?B?aS9XL0tEUmxDcTdZRis0d2ZZMk9XcWJRU0MvWmlYVE5sWFNMeEY5QT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 868debd8-2778-408e-4076-08df5236e0b9
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:46:16.3245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B6S+PqXs2TIHcLJQJHh09ezP+I7s0R/MDdLZ2ALEfpRaQXkvUA9BVGCIj5+0CS9QsmRcRbesmr1BMtr+Ml/W0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB5987

On Wed Dec 2, 2026 at 1:01 AM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> Prepare for warn_on_once!, the Rust version of C WARN_ON_ONCE().
>
> warn_flags! now takes a bool for "once" instead of bug flags. The once
> state is kept as C does:
>
> - When warn_flags! uses the bug table (x86_64, arm64, riscv and s390),
>   set BUGFLAG_ONCE in the bug entry. warn_bugflags(), which replaces
>   bugflag_taint(), builds the flags.
>
> - On UML, ARM and LoongArch, use do_once_lite!. A WARN_ON_ONCE() C
>   helper does not work. The helper would have only one once state, and
>   all Rust callers would share it. After one Rust caller warns, no
>   other Rust caller would warn.
>
> warn_on! passes false, so its behavior does not change.
>
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Tested-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
> ---
>  rust/kernel/bug.rs | 47 ++++++++++++++++++++++++++++------------------
>  1 file changed, 29 insertions(+), 18 deletions(-)
>
> diff --git a/rust/kernel/bug.rs b/rust/kernel/bug.rs
> index 3b40b0bd37b5..9efb63e00355 100644
> --- a/rust/kernel/bug.rs
> +++ b/rust/kernel/bug.rs
> @@ -6,14 +6,28 @@
>  //!
>  //! C header: [`include/asm-generic/bug.h`](srctree/include/asm-generic/=
bug.h)
> =20
> +#[doc(hidden)]
> +#[cfg(not(testlib))]
> +#[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
> +pub const fn warn_bugflags(once: bool) -> u32 {
> +    // Same as `BUGFLAG_WARNING | BUGFLAG_TAINT(TAINT_WARN)` in C.
> +    let flags =3D bindings::BUGFLAG_WARNING | (bindings::TAINT_WARN << 8=
);
> +
> +    if once {
> +        flags | bindings::BUGFLAG_ONCE
> +    } else {
> +        flags
> +    }
> +}
> +
>  #[macro_export]
>  #[doc(hidden)]
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(CONFIG_DEBUG_BUGVERBOSE)]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
>          const _FILE: &[u8] =3D $file.as_bytes();
>          // Plus one for null-terminator.
>          static FILE: [u8; _FILE.len() + 1] =3D {
> @@ -52,8 +66,8 @@ macro_rules! warn_flags {
>  #[cfg(all(CONFIG_BUG, not(CONFIG_UML), not(CONFIG_LOONGARCH), not(CONFIG=
_ARM)))]
>  #[cfg(not(CONFIG_DEBUG_BUGVERBOSE))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> -        const FLAGS: u32 =3D $crate::bindings::BUGFLAG_WARNING | $flags;
> +    ($file:expr, $once:expr) =3D> {
> +        const FLAGS: u32 =3D $crate::bug::warn_bugflags($once);
> =20
>          if false {
>              _ =3D $file;
> @@ -82,10 +96,9 @@ macro_rules! warn_flags {
>  #[cfg(not(testlib))]
>  #[cfg(all(CONFIG_BUG, CONFIG_UML))]
>  macro_rules! warn_flags {
> -    ($file:expr, $flags:expr) =3D> {
> +    ($file:expr, false) =3D> {
>          if false {
>              _ =3D $file;
> -            _ =3D $flags;
>          }
> =20
>          // SAFETY:
> @@ -101,6 +114,9 @@ macro_rules! warn_flags {
>              );
>          }
>      };
> +    ($file:expr, true) =3D> {
> +        $crate::do_once_lite!($crate::warn_flags!($file, false);)

Nit: given that the content is a statement and not expression, it's clearer=
 to
write

    $crate::do_once_lite! {
        $crate::warn_flags!($file, false);
    }

Best,
Gary

> +    };
>  }
> =20

