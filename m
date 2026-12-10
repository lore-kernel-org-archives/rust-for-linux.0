Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796905219;
	b=ySTEJwnndD5cqENo8redbmtdnEeloZ6vpNTUEeppiy7puqJqqr3fn4L5J7Q5kUZJpdxd
	 Sx8X4v4sUhfV1avjhyLwKkxrkWfCRLYxF87fi+gxPUCjjbUB3JBSqV0pRvNIlv5l2754d
	 XbiqF7zUgUvUGXPgp7K+MikCLugJYbvy9pS0NKp8UvQ/JC7fgPpAvrWEUmoAJSotRRcQk
	 UPZKCd8FvU9qJ5K8TOaDTyrFFlrSGYZueQzokTFO3TcoevmZ4D2X98BFZ5dvLwZxLGj3R
	 Eh2jycgQkY6Eos3MFncNeATKqaZt3VY4R+ocAXxmVuEWy+E2xDDpyQN6Sg3JKXNBHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905219;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=sFXlNTrA4k+gVf737dMi1XrYz4Yxi1aU+4WZO1djB2I=;
	b=wFV7SlnIWvLUvVsV5s6FWW/eC6qbRdXBwj7dXop7wh7Yp5Mg73WTz5xD4irnG/FC0EZM
	 j0teSiNjf/lcgJvPIJsG9YtoMpDbi2a//I9CW2+WL8Yty3oX7mGPwHS5IoIs8ijLmRe01
	 KkuIae55VNl68/eAn3hbqXcEHoOd7xbB6c0T3PVjiHR8vh0c1l8+XsrVNkAv+2zh9fsmc
	 JlffnGq7eonv1E70ZaToovbhjFI9/XGFmlGRtbEoXLj3jAeHOXs25SUZbsKVKM3s8mXIx
	 hWMlO6yNGViMLF7d60UIyJeJ1GRUSgZWNmO4v25CGcUE2+Kx0PMF9Aj787nF6fSNRBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QcgpnprE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.132
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021132.outbound.protection.outlook.com [52.101.100.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EBA606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11EBA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=QcgpnprE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HlIey79GoJK6u/K/2mBZmnltZgJRCTVJWoo2AglKF9hNwivlL8wHsTpsQINpbL9DQsRPSdBArlT76huZNx8wB66ekQ75Hfc+OJ0GUwLYdkkFSvHIfHbrS0TZB+CzfGKhlUokbNFDOrI8aVlnxpoiEyHb4lWN/UktDmlahRm8bZuxRMepiVNWyf27yaJLeqaeIlwb8jxBGJ52Br5HZV+L6rmbjw47iBeDd+0D/5JqxdGFPzKIFRGX9Xa52+SIampXk+TJG0tRwATjREBmx7D9M6U1Fi9eQ1aQMQwtbDmz/gu4XZCTLuaXuqxTLEOP4eC6YmxBV9rALnROtojXsCMJQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sFXlNTrA4k+gVf737dMi1XrYz4Yxi1aU+4WZO1djB2I=;
 b=PVVxRvxvTy5SCNNpGt3NCLcvqK1VrCyPkKg8JBebCHXCzS5FK0UPrhjacbT/NPa/PO0JkeZwNVIhhAoRQitKhKkxS3NFK5VafRb3OPcLheqgIgwpZTjo4Vif5Mm1vIO3GV9dILavgFJXXF4jTHQMNAu9Wj1+BJ+/t1cX+TWDrhwbQK7bZBRaqh6TRZCv1YBtwkHjAm7vMt75rEYVHTrjuHzqhU73O1vMVinGImoN09h2fzynVKOrQi93kD//ampJRVtAm7etyg49Rz3u/kbFPueANpH5l+7Ifolob8Kl6ssNPDXEzMccgfzKYtTSStHy8mdnzvszeWBx5WVpvrHk3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sFXlNTrA4k+gVf737dMi1XrYz4Yxi1aU+4WZO1djB2I=;
 b=QcgpnprEm0SJR+raEuHDlI4l7FJ02zl+QV7V5GjS6vyy+4WybCg0hm+1Xp/gr3Ey/xbDnselnJjlDgZ7fdEiKs1T+u0K05ijlSiZAuGOSofC9qpJovGEOYWGWIngf1lZYje5ZIqzvikw0q/vn7V6lJj4S5Emm+4OVmcB99eDTXY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO2P265MB5806.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:271::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 12:20:11 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 12:20:11 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:20:10 +0000
Message-Id: <DNH1QHQ00UKC.1O0I3H55CY059@garyguo.net>
Subject: Re: [PATCH v1] rust: core_builtins: Implement __aeabi_uldivmod()
 for arm
From: "Gary Guo" <gary@garyguo.net>
To: "FUJITA Tomonori" <tomo@flapping.org>, <ojeda@kernel.org>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <ardb@kernel.org>, <arnd@arndb.de>, <bjorn3_gh@protonmail.com>,
 <boqun@kernel.org>, <chrisi.schrefl@gmail.com>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <gary@garyguo.net>, <guptarud@gmail.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux@armlinux.org.uk>,
 <lossin@kernel.org>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>, <rust-for-linux@vger.kernel.org>, "FUJITA Tomonori"
 <fujita.tomonori@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261210115726.68522-1-tomo@flapping.org>
In-Reply-To: <20261210115726.68522-1-tomo@flapping.org>
X-ClientProxiedBy: LO4P123CA0539.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::10) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO2P265MB5806:EE_
X-MS-Office365-Filtering-Correlation-Id: 75075c62-8f84-4c80-576c-08df56b7efd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|10070799003|1800799024|376014|366016|261102123227099003|261102130727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261021135927099003|56012099006|10067099003|22082099003|18002099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	Md8eg3xRum8fq/kDx90nrFQU5ECtmQQcS6H9tutQUXwtRr0zerjGgFE+QBWiTqor0H3AqF0Jd3IooPigrkqEqAMsllJV0QiJjfcrEOpHjXaF8NWcqvN0GDqfT5mjoVfdLJLs8q+C6W6LTWGlpMacKUDevV3klCuBh6cX2vLKhAdI/gb6/k2rQk+BH/HF9++2yWuib3AdXLgTh5YpchjphUVqkJvimNy0+ayZPY5QOgTqE7gFQiTgR7GqIIiVdKQ3bY8SjVINwtCiEAMalPjxqQmZojNyE9ahphTo/ILX7ao73j5nt/QtGxUpR0XU89In7dCkkA9DqA0iC2H5GJtB8NjBQUPHpM4J6oAJ18p1elZ82LI7n8fUEgNUmZh6D9z0iKVsoDUJON7SZ2wDJvDCig2g+f/YVfmOXx2EWmKwlorKYXKbihIcSPX7eSzipCJNWDSVHAccRnWVS5ApYoEN3GmIE9KTBeqi5GkI/je8QZdSXq1WN9wT1ggFaE74UHnBsZCALqSo3QSHWoqsbhafS4sAEqWcRwvrJRgqO0DacfG1eIs5D9LnOtKwWLCj9nAJC/xyg0QwPWEfk4MaoxfNXxrL1TPTx5VWjoPdPdXeK8ucWInFr2rG4jn/r9LtuZ235uIZP/0f74UoeJn159PEEjYUma4RPlAKbw0ZrWFkc+4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(10070799003)(1800799024)(376014)(366016)(261102123227099003)(261102130727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(56012099006)(10067099003)(22082099003)(18002099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RTRJdDd6SlBRaVZzRzRFWGF5Q241YmUxZkc0NnlXbFVVQ1A1OU1YVUNOeTFI?=
 =?utf-8?B?dC9iOXJkc3pCeUZtbXlBUFlkS1owTFdqdzFYOXl0K0JqbUNSRnJsdUs1bEtO?=
 =?utf-8?B?WGNOeXA3SHlyeHExR0orZHQvdVZGb2JaaitoTERoTEs3RXA1aFlxN1pWUkVq?=
 =?utf-8?B?bWVIdHh4UkZ3UG8wS3FuVUNxY2xFUG03MzNuQ1l0VHd4bWdWNit6cWZzS1FH?=
 =?utf-8?B?T1VsbW9CSllTVGU2WnNSTG5Pb0kzbGszYjJtcVljOEpkU0tMWlp2Q29EZ2Zt?=
 =?utf-8?B?Y1ROY0d0NStFTFc1dVduL2sxcXIraEljdkYyNUFNTXdLdHBxZ2RJcWIwOExK?=
 =?utf-8?B?dG8yQ01hZVBiNCt0bU1zbm95RlFNbkdIU0x2TzZwK1VITkl0bFlFWSt4eWNN?=
 =?utf-8?B?Smw1WUUzMXNoN3pUY0o3dXVsazBzL28wcE5veFdvUFdTYWNLM25CcmVZeCtO?=
 =?utf-8?B?L1VJNDFEeUZNY2Q2aEt3WGdRQ2VaU3BDSkpoZ3NhZUNERnQ2NE1EbVBha0xw?=
 =?utf-8?B?clZNYVVuWVB1YWNabDZkdllUUUt1aDZ2c0I1ejhjdDZUZXg3VkhRTVZYSWhU?=
 =?utf-8?B?SWl1MlhVU1lRbGNncGRZc2xrbUZtM1h4QmFpOEQzcDBGb3NuQVFhandkVS95?=
 =?utf-8?B?Zm55Q0hpN1drNDZrTVVUc0VCNzRxbDhFNjFSVEdNcllMZWE3UVhJY3I1UGJ0?=
 =?utf-8?B?eHlzZnM0SytqQUJXVHZQUWtwdG1SN0VMTVdyYmFwRGZ1YWYwZjJacHlBZ3lt?=
 =?utf-8?B?ZlZLaENXOVhjaGRVWmJOUzNoM05yd21qWGN4dWNkT2lnZWFGTlVkVnlNdVlx?=
 =?utf-8?B?Q3Rza3F6OFVLTExobTNuS1ROeHh2ZG9WTHJIeGJMdm9STE0rdnM2VWZjdGR5?=
 =?utf-8?B?dEpyMUFCZG5tS1d4dHdvc0dWNnhwMVZndkJWZHlmRmNJd1FZa2NyWXVxUVFa?=
 =?utf-8?B?c3p5L3h3NXdMenNEZmxMcjF6NWlIcFZodHBEVFFKVUN1bVJkdW1rbldpZEha?=
 =?utf-8?B?bFR6by9GY1h3MCtLblBOY1NiL1Z1OUdNNnk2cWY1aEZKejRaK3lJUnFiR3J4?=
 =?utf-8?B?N1JrTVd1ck9MODAzeTZ3aWFIa0dnYlk4TEtucEFTQm03QkhzWmNoSzgvRURr?=
 =?utf-8?B?TllTY09kcnRZNUdPTTBNeXBnaDlvVzBBblpVekxZblF2VWNTMUQ4YjhtQllq?=
 =?utf-8?B?YVV5d0xGUmtTY000NWMvRzhIYUl3RUttckllTGhpNGRxSVlVT1RPTFFGMHlW?=
 =?utf-8?B?b21qK204YTAzQm5vR3loalIyKzNDbG40U1RsVjdNR0hITmxpcTNkM0JuU1dz?=
 =?utf-8?B?ZE1Eb1UrMkhERkFvV2dnbEdNSnFJa1ZwSWFpY2RrcjFseFVTT21rRktNM3I2?=
 =?utf-8?B?RzU0Q3gvQmczM0RNRFJKWm5FVnVCTXFGcE5jdkdlQjMxZHpqeGxuaW9LN3Vq?=
 =?utf-8?B?Mm1jK1JWdEMwYmV2VHlwOG0zWmE3YWkyUjFxNTdnZm40N2hqS2tTR3JuVVRQ?=
 =?utf-8?B?SGtGTlpqcmFpdWhVb3VXR0RGSnhVeEtvOEtWVVNIMHEvN2NZbGo4V2ZpMmZr?=
 =?utf-8?B?WGozL3dPY0tzaURxYUlCWCtmQUpKRyt4cWdQVTd2NWNaMDRwTkpSWUpoaGpw?=
 =?utf-8?B?TjNkMWl6REw3azE3c0pIWGJreWVuNmR2RHRJZXNIcy91NHJrenhaclFabmFr?=
 =?utf-8?B?Y282QUZXNWpJRmhqRkpDT0phUmtycWtBdk5JZnMra2laMURWcVMvb2hvYmNR?=
 =?utf-8?B?bTlFbVBMVnMzckszRG5lWG85alg3ME5Td1lSYzUyT3Q2R2JqNEJXU3lPamp0?=
 =?utf-8?B?SUtxdmdtS0dwc2g3cTd4T0daRjBtQjRxZVA5YnBiUEQwaUdxOXZTZmd0dXp5?=
 =?utf-8?B?NzZCZE9WR3dSVmdyZk1BSkpHQTBXUHV4U0tVS05UNHVPYm0zWEtDZUVybXRX?=
 =?utf-8?B?ajNiMHpWcDg3c0hBMHNMS04vWVVQbGgxbXN6KzNPOVBnaTI4Nm4vYU9vWmk0?=
 =?utf-8?B?K0lVS01JQVRGTmZOOEdoT09ZVDlWaUVpYy9OQmVqWXRHQUZPMVBEQlVwWGl1?=
 =?utf-8?B?RFhDZThUdmNVYWN1ZjZJWENtYkFTNXlzcjMxSmJwYlArSkIrVVZuaStTNlE2?=
 =?utf-8?B?bVc5STNLR1pKQjZMZlo4ekc0OTVYSldJWVhiUkl1aWpPTmhYc2gzdHNhaW5a?=
 =?utf-8?B?N2FCK3ZsbTljQ2lvdllDeXhXaFhBV2lrS2wyUVE0amxxRytDcDRtcC9YQ3U5?=
 =?utf-8?B?aDJ3SjhaUnJIUmJZS3RzS3oxWUZHSHczOHZMWUdZVUVKbVFNNzdoL3ZNQWcy?=
 =?utf-8?B?M2t2RllyTVZwVmhNN0Z4MXdCZ1JUYmErb1NJU2lUZmphVVhFaFVlUT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 75075c62-8f84-4c80-576c-08df56b7efd2
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:20:11.4001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PXfQZYn7wv1u62pzA3zvgn6OS0+csB/YFKhboVRNk2qx4/Gy2jP1eTy1cdtT0gCnwYmcx6OYurlUlLxe1YpNVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO2P265MB5806

On Thu Dec 10, 2026 at 11:57 AM GMT, FUJITA Tomonori wrote:
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> On 32-bit ARM, core calls __aeabi_uldivmod() for u64 division, for
> example to format integers. The kernel does not provide it, so the
> calls from core are redirected to __rust__aeabi_uldivmod(), a stub that
> panics. As a result, printing a u64 value of 1000 or more, such as
> pr_info!("{}", 1000u64), crashes the kernel:
>
>   rust_kernel: panicked at rust/core_builtins.rs:92:1:
>   __aeabi_uldivmod called: `u64` division/modulo should not be used
>   ------------[ cut here ]------------
>   kernel BUG at rust/helpers/bug.c:7!
>   Internal error: Oops - BUG: 0 [#1] SMP ARM
>
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails to
> link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is written in assembly.
>
> Add a KUnit test that formats u64 values on ARM.
>
> PPC32 has the same problem with __udivdi3() when the kernel is built
> with CONFIG_CC_OPTIMIZE_FOR_SIZE. It is not fixed here.
>
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Nice, I wanted something similar for ages, but got time to actually do this=
.
Thanks for working on it!

> ---
>  rust/core_builtins.rs | 39 ++++++++++++++++++++++++++++++++++++---
>  rust/kernel/fmt.rs    | 11 +++++++++++
>  2 files changed, 47 insertions(+), 3 deletions(-)
>
> diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
> index 5eaabff87601..5b3748a513da 100644
> --- a/rust/core_builtins.rs
> +++ b/rust/core_builtins.rs
> @@ -9,6 +9,10 @@
>  //! runtime for simplicity to catch mistakes, instead of performing surg=
ery
>  //! on `core.o`.
>  //!
> +//! Some builtins need to be implemented instead of panicking. For insta=
nce,
> +//! on ARM, `core` uses `u64` division to format integers, so
> +//! `__aeabi_uldivmod` is implemented here.
> +//!
>  //! The stubs are here and not in `compiler_builtins`, because the compi=
ler
>  //! would otherwise decide to convert calls to [`panic!`] into
>  //! `core::intrinsics::abort`, i.e. a trap that would print no message -=
- please
> @@ -88,10 +92,39 @@ extern "C" fn $ident() {
>      __aeabi_dcmpun,
>  });
> =20
> +// `core` uses `u64` division, for example to format integers, and the k=
ernel
> +// does not provide `__aeabi_uldivmod`. Only calls from `core` are redir=
ected
> +// here (see `redirect-intrinsics` in `rust/Makefile`), so other code th=
at uses
> +// `u64` division still fails to link.
> +//
> +// `__aeabi_uldivmod` returns the quotient in r0:r1 and the remainder in=
 r2:r3.
> +// A normal `extern "C"` function cannot return a value this way, so it =
is
> +// written in assembly. It calls `div64_u64_rem()`.
>  #[cfg(target_arch =3D "arm")]
> -define_panicking_intrinsics!("`u64` division/modulo should not be used",=
 {
> -    __aeabi_uldivmod,
> -});
> +core::arch::global_asm!(
> +    ".pushsection .text",
> +    ".globl __rust__aeabi_uldivmod",
> +    ".type __rust__aeabi_uldivmod,%function",
> +    "__rust__aeabi_uldivmod:",
> +    ".fnstart",
> +    ".save {{r4, lr}}",
> +    "push {{r4, lr}}",
> +    ".pad #16",
> +    // div64_u64_rem() takes the pointer to the remainder as the third
> +    // argument. r0-r3 hold the two u64 arguments, so it is passed on th=
e
> +    // stack at [sp]. The remainder is stored at [sp, #8].
> +    "sub sp, sp, #16",
> +    "add r4, sp, #8",
> +    "str r4, [sp]",
> +    "bl div64_u64_rem",
> +    "ldr r2, [sp, #8]",
> +    "ldr r3, [sp, #12]",
> +    "add sp, sp, #16",
> +    "pop {{r4, pc}}",
> +    ".fnend",
> +    ".size __rust__aeabi_uldivmod, . - __rust__aeabi_uldivmod",
> +    ".popsection",
> +);

Let's use naked_asm instead of open-coding naked function definitions.

    // TODO: Switch to `extern "custom"` after MSRV is bumped above 1.89.0.
    #[naked]
    #[export_name =3D "__rust__aeabi_uldivmod"]
    pub unsafe extern "C" fn __aeabi_uldivmod() {
        core::arch::naked_asm!(
           =20
        );
    }

The inline assembly itself looks good to me. `bl div64_u64_rem` could in th=
eory
be `bl {div_fn}` with `, div_fn =3D sym bindings::div64_u64_rem`, although =
it
probably doesn't matter because that function is in a different codegen uni=
t so
LLVM doesn't need to be able to see the dependency, but it is good to have
anyway.

Best,
Gary


> =20
>  #[cfg(target_arch =3D "powerpc")]
>  define_panicking_intrinsics!("`u64` division/modulo should not be used",=
 {
> diff --git a/rust/kernel/fmt.rs b/rust/kernel/fmt.rs
> index 29582b053ab1..a63c5689975c 100644
> --- a/rust/kernel/fmt.rs
> +++ b/rust/kernel/fmt.rs
> @@ -295,4 +295,15 @@ fn test_ptr_formatting() -> core::result::Result<(),=
 crate::error::Error> {
> =20
>          Ok(())
>      }
> +
> +    // On 32-bit ARM, `core` formats `u64` with `__aeabi_uldivmod()`, wh=
ich is
> +    // implemented in `rust/core_builtins.rs`.
> +    #[cfg(CONFIG_ARM)]
> +    #[test]
> +    fn test_u64_formatting() -> core::result::Result<(), crate::error::E=
rror> {
> +        let cstr =3D CString::try_from_fmt(fmt!("{}", u64::MAX))?;
> +        assert_eq!(cstr.to_str()?, "18446744073709551615");
> +
> +        Ok(())
> +    }
>  }
>
> base-commit: 9950642ea42be282b78454b9462c58f554983f88


