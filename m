Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826077;
	b=o8YTPnaNzv0k1yjGxhm9RuPHRBxSAji0mRps9oT9ut2IIWZrPmoAQgSjMbFM2hv9PoqW
	 SDCLfpBQkvUU/yLglDwel56xkF/RJakR3T0u1jv7NQo7mhZXxh7oxXeBxfEJwFz+4LdMy
	 0T0LkeNRYOWuRbvZlJUBIpmlJtlmy70atF0EwMwAIhFoDjQt7KlntyRSU7jYv6hpgfNnE
	 Pvog0enf2Z9cYonYukdOwQw9OJ/AZAPy4mRYN7nkmsQhzyFRa3JgD1FsV4X5BEkrMFgTD
	 uTjYk+H0/aDLCAIDsK/rdfP7OS3aZl3GXj1K83hgmlRjyc0yLyyW3iGxvN1fbqyW6oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826077;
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
	bh=fOp0BtGFXF0LFbBwzK+bvXTo5XpSYhUneqlkCmQSPnk=;
	b=YamkO3OcxxCtBuSqB399fWdiPPcldozFV5YP8MN/fHOSfzMrU+Sxesy+U0b+HI1qYSs7
	 Yr42sB7CtvxFiL5tYhJIgyvcLrAYfZXU62yi0QzKxRUn+kWTjTTzkWGK7l9WEx//1NSQA
	 YJ9aUZDPlNnqzUoBr4Uqd7knWiy6mXc/VuwKUyeHB1AsSWm8AvIaXQ4L9ZZnxSEnlY03D
	 LyFt705kTp0UmNcST8XqI3l/4K4ayMtWoVeIdRX43+RPrXiza4maHzLErNgUOAp5iQfAb
	 bM91xoBo4yBS1hZ3wULrZ0gZWsEmhCj51DcUQfIcPp4NznkZlBqH4vAGgxrnZHlFi2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=CI9k8SdW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.78
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021078.outbound.protection.outlook.com [52.101.95.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C105606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 14:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C105606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=CI9k8SdW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rbtca9IOiyQzjMjfh4AFID9AL/xSdJ2/K3JTaS+n2zMEIzZSvaHmsFi7doWM8+UpnKxAzGJqMrISFFUq+MwQd0eeMO9Kq/Je0pJt2wBhuSA0gl/9sq1ddzF+373O/b6duV+VWUvY+S7nUMbhhWAE52p7Ao4ac94IFL4+JuHftkTPAa2zbDRmvnc5NcmmwXWZOkciD2bXtR09CtcKTXCt9l3lNr1julhvclNJpDiC7PPecssNPeQSppv3yrXrI4U6zw+FojqGiblflQIuM47hIFbdik7jIwtz4h5jyeSztA4aY9jrFhTE8S/ToAnLLIW/UoswpN89Ul68z7XMe/TmIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fOp0BtGFXF0LFbBwzK+bvXTo5XpSYhUneqlkCmQSPnk=;
 b=ZVD6CwNkRmuIovaNSHywd/2XNX6UWabaKQ0XBpsXONgYo5zGAmQK2S2Z4EtPKQ5o6PTyvR9/Of/OJSRVZbVjTXTD2Kt2Hu5J3K/eHT55erVKmPsApx2wS5EUtGvSGmxWUiSPD1KZbs+HE9Hv3Z08ltL84JyHmV48coEJ4IyPsdZz2khgJexspt3Hx9xcF1NMahNqDALk6VHjuF9eVHdIk4Wc6LjZn72iPX79ImqH5qkF9NrMBq3G0LOyHuZ+9CquYtq+DZVoopiWWwSbi820tO2/fcaI5LlT/zNv2Ew3PPbxE7RlCPh8c9fU0yYATdY6Xs9bPJFbsM44sb34CERVEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fOp0BtGFXF0LFbBwzK+bvXTo5XpSYhUneqlkCmQSPnk=;
 b=CI9k8SdWKyajTD747jA6f+E6Q5mfmKsHAzPauKNYNjXCnuvwefnWuqjxG8p/1MweXDbPh4VcfB2bdJRURaIAiRhQSXaGDM4z2ZfuvhU+/CdLrp3lU65d/vw9PIiU0ez0xyKe4reE0ZHfTUfyOS2Mq844HSYzr6mjow7QG9h4uSw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB6440.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2cd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:21:13 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 14:21:13 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 14:21:12 +0000
Message-Id: <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net>
Cc: <a.hindborg@kernel.org>, <acourbot@nvidia.com>, <aliceryhl@google.com>,
 <bjorn3_gh@protonmail.com>, <boqun@kernel.org>, <dakr@kernel.org>,
 <daniel.almeida@collabora.com>, <fujita.tomonori@gmail.com>,
 <gary@garyguo.net>, <jpoimboe@kernel.org>, <lossin@kernel.org>,
 <rust-for-linux@vger.kernel.org>, <tamird@kernel.org>, <tmgross@umich.edu>,
 <work@onurozkan.dev>
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in
 prohibited intrinsics
From: "Gary Guo" <gary@garyguo.net>
To: "Miguel Ojeda" <ojeda@kernel.org>, <tomo@flapping.org>
X-Mailer: aerc 0.22.0
References: <20261104231007.1240323-1-tomo@flapping.org>
 <20261209111957.15731-1-ojeda@kernel.org>
In-Reply-To: <20261209111957.15731-1-ojeda@kernel.org>
X-ClientProxiedBy: LN2PEPF0002027C.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::559) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB6440:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ea674f7-26be-4e6d-1968-08df55ffadfa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|23010399003|366016|376014|1800799024|261022105027099003|261021133027099003|10067099003|261021123027099003|261028144727099003|56012099006|261102123227099003|261021135927099003|261009223027099003|261026130827099003|261021130227099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261022075727099003|261022115727099003|261021121427099003|18002099003|22082099003|4143699003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	RHVwriiCE4upVi2TJka1YyC/pUMvmV/lQIx+BxhgaOGXia2Dj26z3DRyP2IYdO1T01gFeOX+24oyEOhp88ckDHuppeTdOQR8qx5G3YWWQ+ULhe1+jxEFbM72QJoWHAUj/THLiExh6wNO8Mhe8IyLaVznTzUaEFOF5CttcLqx45SxdxhZe5KAzJoP73MdR50kkaurHQsaoemmeB1tkdYva9chThrE+z98iFsNZs6PXJJlKEF7kIsy0purrWqM4vVm0sUtrUDZvapOht74CJnrZnfSJDB0/c0230OA0SA2pSdWYUeFbgEgkS405uRCJOMA/hunRkBJbjhHlwqVSbLK5Zs94OTqHI4Pf/65mdKAHci77EOtWlsKv75NKYX4YbdJwlJAQ10j0dLxw45tDv73WtVk3Y6LxlEvj8GclI9so/N6cGOXp7HFrQFgs2JgZF3x7FNXkZ7g6OV/mm8075fUDXosdfWB7nkKugzX3nX9SWW5nWuXsyR2mJHH6PyDHwR29bb9GaZl3KvlumDgtv/wq/4wxHS+/GUd0FiE93+xKO37Op9VjZXA0mILz2GJzm2K9/Jn5VjK7HxcBJHgv5z/ZxSYycrVP6VTIxmc7AxF/9hqyJ7RvBlOgZDn0P6iJtGVkEknOyR53cL8apmcbV9oPDm65xh8Ex/5llsUgiYE5BA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(23010399003)(366016)(376014)(1800799024)(261022105027099003)(261021133027099003)(10067099003)(261021123027099003)(261028144727099003)(56012099006)(261102123227099003)(261021135927099003)(261009223027099003)(261026130827099003)(261021130227099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261022075727099003)(261022115727099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UFlMcjU5dDhMdDd3dThCYUM3S1lXNkZHbmVvdSt6VnpEVmt0aURwazh5eCtK?=
 =?utf-8?B?WHJPLy9DRzRRYy9qNDJ1QlM4S1NySm81RWM3SmtOLzNxMHJwM1N3OGpnamFU?=
 =?utf-8?B?b1ArencrOXBMTkp5Uk1OcGNrQ3AzN2VBVTd5N001b3NUalpPNVFRMWFTTzZK?=
 =?utf-8?B?cng1S0dKWEU3djdOVjdacFk5ZWwrRUwySVdCUEFPQno0cVJTaWJFSGNDdHRU?=
 =?utf-8?B?VVllckVxYnA2VGthVmxXbk9TRkxQMFVkV2VVclRLNzljOEpEUDc3SVBJeVZ1?=
 =?utf-8?B?QjhOVWZCK0ZzMXJNNzFYVWFqWUdGTTl5MER1TXpKWmlsVFdHN0c5OGJ5OWVK?=
 =?utf-8?B?UUowMUY3NFg5TTNkL1VEb0MzL3EzdEFWaGc3OGFvSHNxUnhVVnMwdlNGUVc2?=
 =?utf-8?B?QTBMWGl0SGo3Wko1YTZ3RkZZejNXaWlLTUdXd09tRjc1WkYrMVdpR0VQd2tB?=
 =?utf-8?B?bFlUbFg0bVc1ejAzRWIwM1NLNC85Sk5CREZVR0I5bW4zbHVFazIyYnhpeTlN?=
 =?utf-8?B?d0ovSVlmYWlaMXF4TTBoYVppenFSYmZkOVRvbHFLczhrRXJWZitRbHROdVJw?=
 =?utf-8?B?OSs1eWNod3NZb0RSVFhJb1dkSGpGUXlYYzkySzJMOU95SUlFaG9od2hVeTZF?=
 =?utf-8?B?VzlBWjhTU1FUU0swcXE0eUc3RTUrdk4vSmFKZjNHVG05UG1uQXErOFFCSlho?=
 =?utf-8?B?R2FRcG9sYmFvWFV4ZnlNT1lGSXNDdDhEaUtZVVJIVWQ4dklYWWhua0ZlOGpa?=
 =?utf-8?B?MVlKaFo0NnNCY0JkejU1OGNEaFdvVi9JQWRGM1FEVTNkVzJYN1FaRnFaWWg5?=
 =?utf-8?B?NHI0SzQreG4xczdKWmZidFRWeGkzU3BsVmtMaEZmaEFMd1RObFpZTjF6R2Vl?=
 =?utf-8?B?ZU9FemhaUzF3SUhxYmVHbGM4bUdONWp4bWZLRHNqdjBxcUs4cDMrb0JiTUpj?=
 =?utf-8?B?aDNFT1hpclpMS0lYRjNxQ0F6WkF4RFo4Qy82RzF2aFVwMmxVbFFlblQ1Z0tm?=
 =?utf-8?B?c08zeFZJaE5tOE04K2lCWXE5N0Jwc0NaakhMcElxclBjMmRNOFkraDc5ajlT?=
 =?utf-8?B?cHZQSzBPMC9WZ2FtOUFxNVRpYmZDYXVSd2dpdDZaYi94RTFYQ0U3NS9wTGl3?=
 =?utf-8?B?dXVKWG5xdy9hQzBJSlJCVTArUFNDV3lHTVdPUVcySlkrdXE5bnkyV2RaK09P?=
 =?utf-8?B?eVRmQnM2MkRGVVpEeVlmYUpGbWtCeDhERU82Q1ZSZzRDZUdubmlLMnA1R1pX?=
 =?utf-8?B?QXBMaVpkdW83UUtRR1NuVjdCaWhjTFI2TVM3MkZNdUJTNWNvVTNZaW9tbmVG?=
 =?utf-8?B?NDR0NU9rNHp4eEJ6dGJ5THU0UHF6M0xMVlZka1hHOVNUYkNYTXRnTWFXUFU1?=
 =?utf-8?B?MTZIejUxL2lFdlRpUkE5MGtGQTRvNDNRVDhjTmpGa2VFT2JtQkx5WDlOSFhk?=
 =?utf-8?B?OFY0TWFxcUozdWJvTVQ5SHBXSG44VXJ2UHlPM25Md0tURm10dWUxRjhjR3pz?=
 =?utf-8?B?YXoxRERya1h1OVlxMTNibzZja0xhR3JmTnFkdWxIS0ZNY0I2Zlo4bksrVlMr?=
 =?utf-8?B?K09XZXJaZ3JzRDRjRHNzMnJEaHhsdi9SZWRlZmRva0dqVmhQWVpnK2FlK1k2?=
 =?utf-8?B?M2VOa2lJYmdWaTBwaEYwWXg0bGlEVXRuRkRnZjlqS0pNYjR0KzBBTHczV3lP?=
 =?utf-8?B?VklQNXZCUzBHalJoNWhVWE9aUm9PZHlnQllUR21XbGZ1R2ZyREhKSVIyQWVw?=
 =?utf-8?B?dWpCcGJWZ0YrSkRIMlZ6dWpKUnNtYzNMWjN4SHRJWkN4QTJWU3RoVW51K1lv?=
 =?utf-8?B?L05icUYweG5Zd1M5Y05jUyszTkx1czJHYmtJSjFUQ3hmSWdpZEJqNFhEUHM5?=
 =?utf-8?B?d2xJTm15NkZqbFFKZW9GdnAycmd2THlsWjJodjltQytMTlRjejJsSXN6Qjdw?=
 =?utf-8?B?bC8xTE9mMXBaVjJ3THZFbmg2bitESEhYVGdWb0NoekJDMTFKc28vNFN1Tmph?=
 =?utf-8?B?Wk92eVE5RURjb1BsTFNmZGt5SzRWOE96K3YyS3lkZnhhRmlpQmJTNEx5LzJK?=
 =?utf-8?B?TjF1WURHZ3g3ZVpCR3JtWExndTR4YUE3TkpIclNSdE5sSW9UYzdzQlZINmwy?=
 =?utf-8?B?MnkxZm56cXhUSDFIZ3ZNN1JyNjFybElOa1ZERmRxa1BqVkVCOHY0eWwydzhN?=
 =?utf-8?B?REpXSVZYY3YyWjc2N2lxVkpLenBlL0Y4L0tUbThLcXJIbkIzWjlGcTg0KzY2?=
 =?utf-8?B?N0FOOVZWb05iUDRKcDVWOVFQb0M0YWMzeWRxbDVScVNVa0NJWHhmT1JuNXBX?=
 =?utf-8?B?M2VBcGhnTHFCWDBEcXJrSnI2VUJXYm5mcDFmSklock5VczVubVd5Zz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ea674f7-26be-4e6d-1968-08df55ffadfa
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:21:13.4625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zfWnOZKdN0Kz42K9jihb8bCsejssvNOS0mDcM1ZeixFtYCv/bEUEPyWhrjHOZ+OxUALFJanQOH0fuOQcFU+qQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB6440

On Wed Dec 9, 2026 at 11:19 AM GMT, Miguel Ojeda wrote:
> On Thu, 05 Nov 2026 08:10:07 +0900 FUJITA Tomonori <tomo@flapping.org> wr=
ote:
>>
>> Move the stubs to a new small crate, core_builtins, where panic!() works
>> as usual. Add the name of each stub to the panic message, so the stubs
>> are no longer merged:
>
> Looks fine -- I will need to add a diff like this which adds the crate
> to `rustdoc` and `rust-anaylzer` (and the `<...>`s avoid a warning):
>
>     diff --git a/rust/Makefile b/rust/Makefile
>     index a2750a816767..a777e7a2a43d 100644
>     --- a/rust/Makefile
>     +++ b/rust/Makefile
>     @@ -194,7 +194,8 @@ quiet_cmd_rustdoc =3D RUSTDOC $(if $(rustdoc_host=
),H, ) $<
>      # command-like flags to solve the issue. Meanwhile, we use the non-c=
ustom case
>      # and then retouch the generated files.
>      rustdoc: rustdoc-core rustdoc-macros rustdoc-compiler_builtins \
>     -    rustdoc-kernel rustdoc-pin_init rustdoc-zerocopy rustdoc-zerocop=
y_derive
>     +    rustdoc-core_builtins rustdoc-kernel rustdoc-pin_init rustdoc-ze=
rocopy \
>     +    rustdoc-zerocopy_derive
>         $(Q)grep -Ehro '<a href=3D"srctree/([^"]+)"' $(rustdoc_output) | =
\
>                 cut -d'"' -f2 | cut -d/ -f2- | while read f; do \
>                         if [ ! -e "$(srctree)/$$f" ]; then \
>     @@ -252,6 +253,10 @@ rustdoc-compiler_builtins: private is-kernel-obj=
ect :=3D y
>      rustdoc-compiler_builtins: $(src)/compiler_builtins.rs rustdoc-core =
FORCE
>         +$(call if_changed,rustdoc)
>
>     +rustdoc-core_builtins: private is-kernel-object :=3D y
>     +rustdoc-core_builtins: $(src)/core_builtins.rs rustdoc-core FORCE
>     +   +$(call if_changed,rustdoc)
>     +

Do we need to actually do this? I think we can leave this crate out from
documenation.

Best,
Gary

>      rustdoc-zerocopy: private rustc_target_envs :=3D $(zerocopy-envs)
>      rustdoc-zerocopy: private is-kernel-object :=3D y
>      rustdoc-zerocopy: private rustc_target_flags =3D $(zerocopy-flags) \
>     diff --git a/rust/core_builtins.rs b/rust/core_builtins.rs
>     index 4ca92e69a7f3..5eaabff87601 100644
>     --- a/rust/core_builtins.rs
>     +++ b/rust/core_builtins.rs
>     @@ -12,8 +12,8 @@
>      //! The stubs are here and not in `compiler_builtins`, because the c=
ompiler
>      //! would otherwise decide to convert calls to [`panic!`] into
>      //! `core::intrinsics::abort`, i.e. a trap that would print no messa=
ge -- please
>     -//! see https://github.com/rust-lang/rust/pull/122580 and
>     -//! https://github.com/rust-lang/rust/issues/165399.
>     +//! see <https://github.com/rust-lang/rust/pull/122580> and
>     +//! <https://github.com/rust-lang/rust/issues/165399>.
>      //!
>      //! The stubs are weakened in `rust/Makefile`. Otherwise, when `objt=
ool` checks
>      //! `vmlinux.o` (e.g. with `CONFIG_X86_KERNEL_IBT`), it finds that t=
he stubs do
>     diff --git a/scripts/generate_rust_analyzer.py b/scripts/generate_rus=
t_analyzer.py
>     index dc1219736f77..5ec486d8e700 100755
>     --- a/scripts/generate_rust_analyzer.py
>     +++ b/scripts/generate_rust_analyzer.py
>     @@ -227,6 +227,12 @@ def generate_crates(
>              [core],
>          )
>
>     +    append_crate(
>     +        "core_builtins",
>     +        srctree / "rust" / "core_builtins.rs",
>     +        [core, compiler_builtins],
>     +    )
>     +
>          proc_macro2 =3D append_crate(
>              "proc_macro2",
>              srctree / "rust" / "proc-macro2" / "lib.rs",
>
> I would also add a note to the commit message saying that, since commit
> 73bdf8773de4 ("kbuild: rust: disable function merging unconditionally"),
> the stubs are not merged anymore.
>
> Does that sound OK?
>
> Thanks!
>
> Cheers,
> Miguel


