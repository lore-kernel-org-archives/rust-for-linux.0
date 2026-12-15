Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329763;
	b=yq+5498LS2YTEKpkjG36rei1SU0zRhcjKF5pwcr2WnEFniw9Yb/qXvqeUBeQ8W1ETS04
	 GXO8Qgrm+6Dz4S/RU00VeKy5JQz5lLzhCT9T351AilnDegv4RnmgroV+3WTJS0Xtgm60W
	 OIhZjYLuJ/4kS1lGIPDJuZRUaNAUnbK4N8iukFIN208SW1tvP3Pxj8OrDRQL9R01pYR6U
	 m5lUPGIQVLgB/RZ6NDffuOR3VYW6NtIAyvXa0O/1HFnfQJQ3oNc/amxtnZUpJD38fAv7w
	 yUJgcbLD7zVaD/5El70ZkB19p0EEbNoSHmKEBQA1EyOAIKGB2TTVhyJNjnQTanC60pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329763;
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
	bh=yhLhNxqov1aZ/fP4aCWmPwwJPGP744VH2FKTD/XHU6w=;
	b=QjxPEteIJJZO8/X2+AN5oAm2QqrN9m5HxLBGSRdcQEO6LseVb0hmA1i7cZM4KPZQpMEA
	 NpXP71G9egza9h/0q4hMw8Y3GvTMAqtyx3/knLr8dahuTRRyfUvqlnVKNY4U2Z4ThXsNy
	 jiEhqJSS6bYcoHMEwEKIaEwc9UsXQt0gNYDH+eymdILmXwOVb+oVa73JK2c9Fik80gJbT
	 4nHDPO3a+DOixHVLmRezFdlFf4sUYqjjcbGH0x1nmmBK+cT3Ss7k64pfb8Fz7cBHK6D68
	 aHRstVhqPSU7FxXVAdq2vZmnWF0V49XBl066MvwvkXyTzL2E1WAbYvF2D4NRs205+Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=h5L0I8J3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.75
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022075.outbound.protection.outlook.com [52.101.96.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF278606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 10:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF278606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=h5L0I8J3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j+x8alkCs8wEghoGlQ9Hv3+e9ORSK/6Sw5QnlWf4MF4K5D3iiZezKJgc/Mk4NRckONgT1+jg2NqMpgr7oAnJDIMNyi0ITo2KkoXUaArtvnxnKDLjmwij+doEDtiexOKc+M3ymKye/RsCBIjGN/is6PeGNBlTWb9gQvIQBZaSXD2/D/h473BGAHL/5RDigi3HkRP3AJAggSZ9qxkds3XhSKO4+sWGcZeIEZEK345TlIZHsC6i1vBLpMhfijkaqMZqGLGO1CTkHe+6DfozNuyBphXnCJnB4strGckUdeepRpOWfoL/F6hN7kc89zW6gr0vOnpfYkFyeS1xERdVUGb7yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yhLhNxqov1aZ/fP4aCWmPwwJPGP744VH2FKTD/XHU6w=;
 b=bsNjauzZTboUclKL/mH1vjUIZtPXte8HZhcxnk5RQD24ZTamHNTXVSUpfIsM5JmwNv/SklaDynf/R3ckyQH2GtA/J3rHKXdR6vkWi/VELIvzXNEDt8cv6m/udpeUmwTtyMW2Nc9EhHg/BcewHlXTRXDuVXFYrwR9roWpAvXoIkYXOZMQvwmVNitcHk10nxinOoAud6J6bpxhMkw625k0UkowWi3IWoQv8KEhqKZm/yBrnncbwpncn5l9bX4zo6mTUkzEpLEwNToDw/4Uy3E50nZ1WYvAFTWeYOkIpv5+3cWY4Nz8YJBpRkSG3LDYm6EfkF3jPrWztJvSYrIZ3PxP9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yhLhNxqov1aZ/fP4aCWmPwwJPGP744VH2FKTD/XHU6w=;
 b=h5L0I8J3+H2ulYMEz3p+BumJegzlhsadTbofwH6U6aO7HWuZL/GGbjAn9bDIg0kj6H3AKItSM25GlpFbVCoU02ReIM1TP/8x2mr42wIvTQST/P9lpd24EFj6Hd620ABL2ztFz91O4JG6b91iQ9mTGbeJiTZwjewfqGKmfYi9YXE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB247582.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4ad::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 10:15:59 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:15:59 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:15:58 +0000
Message-Id: <DNL8846RS08C.1JA03DDZF8NXU@garyguo.net>
Cc: <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <anna-maria@linutronix.de>, <bjorn3_gh@protonmail.com>, <boqun@kernel.org>,
 <dakr@kernel.org>, <daniel.almeida@collabora.com>, <frederic@kernel.org>,
 <gary@garyguo.net>, <jstultz@google.com>, <lossin@kernel.org>,
 <lyude@redhat.com>, <sboyd@kernel.org>, <tamird@kernel.org>,
 <tglx@kernel.org>, <tmgross@umich.edu>, <work@onurozkan.dev>,
 <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
Subject: Re: [PATCH v1] rust: time: fix function name in Tai::ktime_get()
 SAFETY comment
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <a.hindborg@kernel.org>,
 <ojeda@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261214232204.1214569-1-tomo@flapping.org>
In-Reply-To: <20261214232204.1214569-1-tomo@flapping.org>
X-ClientProxiedBy: LN2PEPF00020249.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::52c) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB247582:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c2bcc71-a511-4c35-616a-08df5a9469f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|1800799024|376014|7416014|56012099006|6133799003|22082099003|18002099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BvmCh1BozVLL2dpekNWn4d2q94+I+qKomGTvoW1JgqcXU3mofaNKDzKpCBeHo1P7bqHcD8uAr2rP8IGvSy7SJbn/L1RcoM61ro+raedJx2N7Jsk7R+pVY4MOXuS8xlMBoj0qVyP3kWedj1ZN59aZJ7ifrR1iO1P7ncOUYLZqrLTEUeTiRMYg8AMCjF3AffE+XKJlaD9wItq1719+MgAnwUSkKtJygRP9cEKNbchZI4rb5Wno85wr3Ux4KMqKJmWeeK3LW0QQOoqrV/c3ppQwqyheqlp4XA68WyYmv0ZMYXcZuRdLxS0lFy8khAP1+QcHFFe9/byLOPKSEwTCDLdmtUXVM+WhmpgE0K/awMAYp7ve63C6xqec18GA5TkUfONO2XCoIaF/d5fYl8Z29UN32wkxpZe7r6zvaqNfKaRGEqwhWMG0M/cUTRD/IN29cLl9mjkUEqTbQQRw8PD/po+mnxNNsrID7c7wVK6XbsPNyxtvyryykvfTLQEyi724g87Gz6FCCvlb5Vd1XIJEuDY2bhdhr7AlsfdXsrzjVfXSC75BOE90/2DmkpyIQUZK7mTMdfvZdjvwvrogc8Qjos9XW/PYf+AEqBuTABVlYfr5h85/aON9bZVBmpO5F/b0eQGQEYmliaL6Z7skJDWWIK2TPzGZn7hnT/xbXbE4SZnKkUE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXR6azRqa09yWXh3VDVuZjV3MVZvUnY0YW0yUCttQVEyVWpTVEYwUU1GNVpJ?=
 =?utf-8?B?OXVUWlNJUFBMbDJuS0lxS0ZMeXpxTG5nUXdMZU0rVXlMdFBMZmVBQW5rTEdI?=
 =?utf-8?B?WVRITHJveUZscGFsYUFGUWdYLzlCcXNRS2RVQlpidWJodUkzYk5HWlZMZHNJ?=
 =?utf-8?B?L0VTQURaQjliUUVUWUlzSVp0Qy9laStVY3RwOExuNGdCOEs1YzJwb0o1akw4?=
 =?utf-8?B?clhrQ2s2eG1TMjNtTk5jSnplNzRhR3FRdWp6VnNrYjE5c2hhbUJwNU1xcG5X?=
 =?utf-8?B?eHJZTGRiWGRSN2I2S1lsK0tmWUNkOVkxRFlIeVBTa0EvUnQ1ZkNBdTRZMk43?=
 =?utf-8?B?a3JvRFYvUUowVGVpajJBZ0lUb256TnU3c0NmandTVFo5NFBCcHNOWnEwVFJT?=
 =?utf-8?B?b0ZzeThFRWZBNjRjaldIckh6T3NaaTBBdDhaYzZjVzliUm52UldBMmV2TmRm?=
 =?utf-8?B?Q00zYTFPa0tTREtMUGV0eXRyTGFlQnEzRk9IaG9oRjJzOTA0MkdQNTJPS0lZ?=
 =?utf-8?B?bVhIK2c2L3E3ME95dldYYW1MZWJMTGw0L0lDL210WlBuUGorQzg4THl4UFNH?=
 =?utf-8?B?VldLSHZpNTNqSzFtd0MrMnczWFdZU0ZSS092Y3M2bUNuODliV0lJb2pQb3hL?=
 =?utf-8?B?MzRMVng5cDJjRmZ4SjNtMm9wSmVkcWptSWlwVFJjOFpkVGFnRkpWdTRjeXg0?=
 =?utf-8?B?RklqczdYNTZvakVIZ3h3UDRjK3VhZDlXTDF2YzYwY3NwK24zWmo3ZjJnWTFR?=
 =?utf-8?B?RXpkQlpFTHlITnVHUy94K0VTM2lPb214OVhaRmkwcUtRb0Q1bmtUeDZYVytk?=
 =?utf-8?B?UGxuWW9iYlBxajROaHJwN1dTdit5dG5ZOXAxVnpPTUpvRXNFM0o1U3RVL2NG?=
 =?utf-8?B?a091MDdIamY4MHdHbVNLaFB6UXNOTEJnNnR4TWkwVEcrL2taUm9QQzEycUFX?=
 =?utf-8?B?TUg0SHFuVTFsMkxzeDI0QWJMa1kvdTFsZys4UllZYmV2YytiRE5SZHFnVlhm?=
 =?utf-8?B?SWFJNGJtQ3pLc2RDSi9XTlVjUTc3dWV4RmVHTVBySDdPRHA0TVlydklJSE14?=
 =?utf-8?B?bUZ6bWJKTE0rRWxHQnRBeTBpVnlyUzYvdFBjT3N1ZlNLYWFFNUIyaTYvZjRD?=
 =?utf-8?B?aC8xbENEQ01PekpzY2FXWFE3RTIyRDhKSjFmSmFCdURLbXBiTnpxUWZhcDJp?=
 =?utf-8?B?SXJrdHRYQ2xOM3hVa25hUVViSlFHei9QUXp3Sk1nMnpUY0kwYzVab3grajNZ?=
 =?utf-8?B?WG1GZkZUazdMVDdobTFGdEFXMkluUGJ1VjQ4RzlCdEpiL3hMNnNXV0ZvVlZN?=
 =?utf-8?B?ZE1Ja1RvUm1xdUF0T1hPdk1tN2RBK29kelZta2tGbjBUY1JsUUQzZ3pvUCtG?=
 =?utf-8?B?WVdhRmNtaCtSdWtMdU4yTFpCU2xqTzVqdWpZbFduSnhLek9lV1FPbU5rWTVm?=
 =?utf-8?B?R2J3T241Zm00LzN5WmdJSVRUSzM3MWFUeDh1N0ttMjFWZ1czMkVQWHdpM3hC?=
 =?utf-8?B?NmZ4N3UrTU53dXcvS1BnbUxMcEFiUHJzc2ZsMnAzNGhkQW1kM1JPL0pLVlpw?=
 =?utf-8?B?eVJMNUpzb0xhV2tBLyttYkdPRzFRYzFyaVVzYVVJZ21rbkRyenFCQVVCQzRW?=
 =?utf-8?B?TytnZFJDMHJzVk51YURSRTNvNWR3YjhGZkh3Y1VabmlhM09RTm1GMmd1VDUz?=
 =?utf-8?B?TllkL1BsUmdscDhmaVcwQ2sycFRtOUl6RGNsZVdqalR3b21VOHdHME9mYnJH?=
 =?utf-8?B?M2Y3MjgwdjhvcHUzbkhvVXc5MXpHcFRYdjhLQ2NuQlJGLzhud3pJbnQ2M05I?=
 =?utf-8?B?aGo2bFRQWk9uQVZJbVdyVm5nYnorRXY1RDI2U0djdm9GNHpqS0Vzalh3cjBn?=
 =?utf-8?B?d1FTUFdQL0tveVFsUDdselZEMWw5blZVMzlGaU1xUnVXSTlMY0t2Q3BJSXhw?=
 =?utf-8?B?eGxhY0JPMDRkWHJ5bXphdW9MLzk1anZOOGFVeUt5SkhoRGFTaExCdE1pdVNS?=
 =?utf-8?B?RTV1Wit5NWhtc1o2U29DVTJ1N000WjdlTlhHTHZSUk9RMExPWXdMQ0ZuNFhU?=
 =?utf-8?B?bGxmUzFtS2Z5UFJRcHJISG9lLysxUS9kNUFtSENYM3VKdUpNU1NjV0ZLRVBm?=
 =?utf-8?B?clVVNDVrNTZIQjEwTnJiUm1Tak1LTmxndWJvUFhJUW0rQ1JZLzRVUnpJRndH?=
 =?utf-8?B?WUEvS3o2OHJLSGFKbGxrcVlLblNSZnU5aERwOGFFYytKZmVHM2RTWm1aclVJ?=
 =?utf-8?B?b0kyWU9MVlhHZWtqY2JmcWZzZXdGaS9wekJWNHhzb2t3OXBDclNmVi9iMzBF?=
 =?utf-8?B?UEpmdTdmbU5EMzhVRmhndEpEdmYrb0JKU21IZDVsYzJWN1QxWWJEZz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c2bcc71-a511-4c35-616a-08df5a9469f1
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:15:59.0245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jY/g4RRtDabhJXC1GWHY9o4yAucVMIU+Z+ox771AOV7nkwDPcQ1tk7kdLAGkSB4tusWqYb2JrSBZnmxPmOnWHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB247582

On Mon Dec 14, 2026 at 11:22 PM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>=20
> The SAFETY comment in Tai::ktime_get() names ktime_get_tai(), but the
> code calls ktime_get_clocktai().
>=20
> Fixes: cc6d1098b4cc ("rust: time: Add ktime_get() to ClockSource trait")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Gary Guo <gary@garyguo.net>

> ---
>  rust/kernel/time.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

