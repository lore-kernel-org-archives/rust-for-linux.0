Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322311;
	b=gF4p8k3Uh8jzU+85zqFbc4FtQmKhhBjke2JserE3rp+j0jVfYOlELKAXYm7x9TvkNFAr
	 8KNdvvuyuDqedNssz202heA3qfWz6j/6UKM938ybsRleqcnUow2qj6OciimMeQb4y1EXR
	 yfRWPm9BkABa4u1Imk2vnFvvNEw5WwQu8XMmnatdI86FBd3SGHddqaZx5mA1f1dP/vIyQ
	 8+UFrhyWdYbDPaCgXjL8xxBYfrlijqHaX36CC8MSjS01WSLEJqucRgXmer53szgcN5wMB
	 KEOOEByOKZp3sCvYJ2VHXnQXIR/MjOzpqL3YhmoD8poc7EIqDGhpShnrklF1k32AGmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322311;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5/rETWwmjyl6uqzoRKMOKWzJ0SVZB+CKZT+q27ot2zE=;
	b=a9Hcebr8TLbEnxQY+0wvh72PbOaBKWgywI9a1kTH3d8SQCSIWvIGhtcVoz+QEyfkexx0
	 2tV1+m/abIc+B3mNw4pnRL7+VGNBbPs4bgNyN5iSjBoyznvMpCcg/q1LSOZm/bpAyX144
	 yl/IBs5Oyh0t9tpf82SMqRoYbvnyTg4Vf+SynPLR+nDYrTwyIQCXOKmE4kxVZR+zqj2L8
	 ckBgAtye2uraTGZAILA8JuXVvAcjfWrKR65RLZzVQ13Se+SFb+6WfK3oyPUpFDFsVJwQL
	 QhlNLfzwKLvp99T1mXrNT7+fnmum5iDOcqwBeP13LUiYaF3AKLs3QN4qoG9kH0oU7YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=RfucGyV+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022130.outbound.protection.outlook.com [52.101.96.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A14B606A681;
	Thu,  3 Dec 2026 18:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A14B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=RfucGyV+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KPgndiM+MdlICWxnnUwBvmnV2x7zQf0IMlvF5itDo+5WQKqF7OL//HpJ2g+HWa81lzyQ46YgTr3mkEH2Emm2yzw+SwOTIk9JWT8CJWhEDtzjYGkMjzi2Euv+TFqQVkf8hnrIDn2h4wh6wXYU0K6B8SvrKGW+cY/9N48ZJnXhTPn/8KqZsMYUKTaLXi6OguhWtypKHae1y7ygBcmAOm8pwBE1ljrSXhvlKeaEDbMAJ5JhhPgWU6SxvCbreFDRjk80lVgCHML+yUiGlgtUekxT3s42NlbQvvJrrbmOOtp1lZcS91sHKoYMjn+fnpfJ57ZHZQ28gw3o3VpunFKoT6vEVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5/rETWwmjyl6uqzoRKMOKWzJ0SVZB+CKZT+q27ot2zE=;
 b=Qcvx8tsNx1amiIx29CNh1ATAxf4359n8D+zfMNbPGtJBSRNDClmp8Ab9LrmrDBdRp50MqrXb85+LhymQ/fisSJsN7GR/eZGvJaUt5wvBHf8dF90fLqGaUkAuSp21XdLaIZBSWXRAsYaW+0SxzQ7TAKdIGjBM8pesdDLtMwnobvVPLtUGNGY3FQnkaHnTe+SSsnlEOEHrwEKS+WAgjkPcnJ8oZXIeluBgTCmie+BXuG1rMmglExVoQeuK+opBDFzshrsY4pEgkubkYiGJ8wG/hjYANTt5tyIK9vf2wl5Ha+SCWmLde2wvuCy2NROICX3SyEnrg0y4eS2jJ7yf+C/5vQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5/rETWwmjyl6uqzoRKMOKWzJ0SVZB+CKZT+q27ot2zE=;
 b=RfucGyV+cybNm14igOAajuEPUsE1G1vpKJ6IjH7O2a01YWV8pz9erDCbbOJ7W3jcq70vXyndjei0LMKmQYqaexCZpvHoG3zmsclMAWseD9TYh23bln3Ifj7GEiWff3CTSC5Utr80PWMrKLUHY+mUiNhS7ueTa5AQ8MweyueRhws=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6909.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:25:03 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:25:03 +0000
From: Gary Guo <gary@garyguo.net>
Date: Thu, 03 Dec 2026 18:24:42 +0000
Subject: [PATCH v3 1/2] rust: generalize `build_error` to
 `const_eval_select`
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-cv-v3-1-bf8bfa2593cf@garyguo.net>
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
In-Reply-To: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
To: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796322302; l=14168;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=vryf0JAzEDeuHU4U7rASims0oRWpQEliLyf+AYvGvtw=;
 b=nktOkFqGmx9Bjn3SQY2DkQ9iDsvMG8UpaCAdvuXdoKpaFJq5EqaHjQbzHeIewzu8gzCRV2psS
 2w+B3TdQX1ADUDje2GCj9WnahOrgonQWAV7B0aUOnVlFjgCYl5AmVAV
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P123CA0349.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB6909:EE_
X-MS-Office365-Filtering-Correlation-Id: 94d2fd17-3735-4cac-5df7-08df516abf8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|18002099003|22082099003|921020|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261102130727099003|261022105027099003|261021135927099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|5023799004|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	QgaKpCgH91WFN8mKpJNxOeI5Lr/qL/+SkwHi5vEjSwmLX7csiB9kYprLkdUOjS5M5rv5zs6q9GXnVxv8TgpygTPWeP3j9eG2B66M55TYDn1oBmwInAGUwwM7Na99tCmQ2a+CfO/Sf8zwhGlgoMBlTDB0j2sCFflYru0ouGDeBRBoh8YqC+axinTLgaPP9fbvCIMhg+4h9Gr225670fmctGe1KQp433DLyowaTvC0IgDpt2hNv5IAckHoXz4sxEgpvFCd+ZBuC/fWbYwKLVcLsY0Kpg2QMQAo9RCXcuoB3YV82opzJSRv7N+XmaMZWHuPHCCh0WZS5era5wYybc/dAl9/AfdSw/UPOFfha9jFCSFke+hyr+2dtfdUWg7Eq5gvWDqYkN0YCYASzyq8rqd40q1XIaYlPyR8XqX38dHOh3uqazJ/Vx3jLTwMDrJLmkz6hEN5HPKoVd3yCSVQU1MIzQQHj3Mmd1BruFSGk16YJFREClPmhleLYMZXslwzTa+LfklcojV5yNyEBsvzRV/JNJO18MjOF6kPblSiG2dEXACFRSaF63uFxfT4+ORfOR825yGCgpkz3GIeq5G2FkYLA03PwXux3cC9O+EEkKBgtRcMXgRIiYeY/aStGZXwrEU6leh/J2BShAw5rqOph8IrjBZgaf+/SC8l6Me1yYKpUmk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261102130727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(5023799004)(6133799003)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGpMVzY3OEFsTDVPNDRWa21TNUcrcC9wTkdwVHhxUnZZUWRUby9JaU5EMFM0?=
 =?utf-8?B?K2poQ084OGI0SXUzMGpmTmhnTmp5Nnp6VDZXMklaYy9EVDd2QWRzaWUzWitu?=
 =?utf-8?B?dUhRT1djQUZqb1plVWxzVWk1aDgzTkd2WWRwWFZEYVhqTEZiZjNZSEYrYnhK?=
 =?utf-8?B?ZTlBc3NyUE5wM000N2UxSFhBR0t1ZEJYU0hKV1BYZ3pnUkJHODVONklIeUpl?=
 =?utf-8?B?TWljWVFnZktwT1pod3d6cWsya3BLV2lTc0EwQ0hiZjBBdXVLcFlqTlVWcVMw?=
 =?utf-8?B?RTNZQkwwT1huN3A1QlIxeG5sSjIvL1VUYkFlWHk4TktvQ3pBU1N0T3kzN0Fa?=
 =?utf-8?B?V243VDAyY1RTTUNRNmE2RFlZTndTVVRJa1pmTmQwWFBiKzBKVWN5eHd3Y0Uw?=
 =?utf-8?B?MUR2UXR0YmxpQ0JQZGhnNVhKN0JOeDA4M0doNjVLa2lLWGo3WUE3WnV2c2JX?=
 =?utf-8?B?alRmdFZvak1ibnA3VWxIV0U0ei9OeWdlRXZwb3MzOUp1WlduOUdXejE2aks2?=
 =?utf-8?B?ZktMTCt6eE1IOGcxYVRRcFZ6clgzcVFOYzFRYUVvSkJSa3JqdFozWGV5aFJy?=
 =?utf-8?B?ajZBdVJlNGxrelY4Ykt4elA4Y0puR3E1WFBTZXF6eVAxN2tuaGxrMkF0aUdQ?=
 =?utf-8?B?THZqaDVnUmNMS3RTQlZqRFdWL1RBbVlmVmowdmdvZlJMSG9kcFl3bkFRMTYy?=
 =?utf-8?B?dG1KWWZucUg1azYwUFJLcW43ZldpT0xkZENacHp1c3VTcUtzVVlyMzlPUFhl?=
 =?utf-8?B?NUJSYXBYNlhZemx5K3oweUN6bjkyTnhYNFBkeW9TOG13WjZ2dDZvSDd3TWdj?=
 =?utf-8?B?VGh6V3kzbzNoVFNWQk54NGl5Unhwb1ZZSmc1Q0hrSHJaU2FaUzd0MVhuM0Rt?=
 =?utf-8?B?ay8rNmg3aTZ6UGprNFMwRGhZOXJBY3RCR3h4amg0YmwzK3lGekJxeDFDWlFv?=
 =?utf-8?B?YjZvNGJ4UHR1ZjFYQkhoMzFIUmRISDBpY0Z6clpJczhRZTNEVTJ2dlNWL0VD?=
 =?utf-8?B?a2lSUjBsbDg1WCtsSEVzTHBFMHY3VG9sd3hUbGVTSWNzTjBkQm1Ga3JxN3Ny?=
 =?utf-8?B?KzM5b2MzMkN5SGVrVisyRzlUUk8rTVVOUlNoZWNjYmVMK2pyTFBmWnV2M2lu?=
 =?utf-8?B?QjdYOEFxbnUwUkJBSUc2MW1GbnpCNlZqeWtVZkxTaEtDZHpQQWxiNWxOdTFU?=
 =?utf-8?B?aDFkTE83M0FrZmFFc3pqZUJDZEFvMFZsa1dwZVM2ZGhRb3oxdnRhd1BnamV6?=
 =?utf-8?B?RURGM1FGQTN3eWxMeWJFRUVZbTZEZ2U3cXdnbWlaU1N0MU1CRWFOWDdkem9v?=
 =?utf-8?B?Y3JBSzJFZ29DR1hNdlhKMURoQmtNRWtoamMwMlRnK3BEZHZNMmo4VmNUTDNp?=
 =?utf-8?B?SnNGeDk0dXBuZ2NxVTh1WVFLMzFPbEtVU0JKVUN2RTVKV0pmOXdEOFNWTkkx?=
 =?utf-8?B?U1BsWVBiQzJXazJxRGtqSG1lVzJwbFlpOEhSYVdvMkNEaTA0KytzZ3kvb1E2?=
 =?utf-8?B?SjEyS1VOb3QvakxtbGNETkoxMEh2NG9kODh0bXZVUzFGT01HRUtxeW9rN3pS?=
 =?utf-8?B?NndVMjV1UDI3YzB0VmFaeWJIRGhNL2kvTzR6YnpzZkdhWGNua3lab1AwYTBX?=
 =?utf-8?B?aWx2enJ6OUx4Z1QxbWl4dzZqOENIL3M3NUJOY2Y0bUpsSFhuaGhVVTBheHpt?=
 =?utf-8?B?elVPbWVUcDR2bEFTTlFxZnRtUE9XRGo2USs4bkI5dmJ4bFJqRU5KaVJCZDVQ?=
 =?utf-8?B?MW9NS015cVd3KzNxTG8wZzRQV0ZTSEQrTWhoZ29hYUZxc3RaYkkwZWRMUDZH?=
 =?utf-8?B?NlFrRzN2RWRuZUh2cEtPR3F2Umk4SU0zVHg3MEVaZnJBbzFSNndudEx6ZTZP?=
 =?utf-8?B?UG1xaVVGYmVVZmJtOUxFOTFXRFJVQVZYZXU0bm10TW0rSXdkVTUvL245Tm81?=
 =?utf-8?B?UkhzU1dtS25DWTBsYTBsWWwzVDBjUHA0WWRrc1dRUm90cnJ2ekJyZlhoUndB?=
 =?utf-8?B?WWVzbUg0cU03R08zdDZEd3BLU0tNL25Ic2tqMGZPaXpESnk1MDNmbzhnTjhu?=
 =?utf-8?B?UUZBZG5MMS9lUEZTS1Rnc1VaU3RmVDBwWnphMFgvNks4TnZSWDVDZjB0YkFJ?=
 =?utf-8?B?Y3FpUGFEOEZaNXF6RERMZmtsVW9XRUMxZjY3Uk1LMXlPK3M3Vyt4T0xtQ3R1?=
 =?utf-8?B?dmcvQlJ5TW9mT1BDYTFzNmpIZ1RzSCs2NEVjSThYS3E3aUFUbE1zWDlySDlE?=
 =?utf-8?B?NnNSTmFXemJ2OThpaE5iQXc1Mm44L1g3dVJJNXk0NVFYR0twampHYkJRclVn?=
 =?utf-8?B?VmR3dG1ndjA2aSt2MktQZVRneExKalJRMEVvTXc0WUJFa01TWUlBdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 94d2fd17-3735-4cac-5df7-08df516abf8e
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:25:03.3189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OXU3pVMZZmvRHhdnJcTDetTaJEbjEesiB6aD7of8gL57kiRql0ivTcJ56zuQ2H4u/pnIPyddnzn4RtfvFwD+IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6909

Generalize the `build_error` crate to be a general-purpose
`const_eval_select` instead, which will be the home for everything that we
want to behave differently depending on whether it's in const-eval or
runtime.

For this to work, the build is reworked so rmeta/obj generation are split
with different cfgs. The object file generated is always linked; in the
absence of CONFIG_RUST_BUILD_ASSERT_ALLOW, `rust_build_error` will simply
be absent from the object file.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/Makefile                     | 64 ++++++++++++++++++++++++++-------------
 rust/build_error.rs               | 31 -------------------
 rust/const_eval_select.rs         | 32 ++++++++++++++++++++
 rust/exports.c                    |  6 +---
 rust/kernel/build_assert.rs       |  2 +-
 scripts/generate_rust_analyzer.py |  8 ++---
 6 files changed, 81 insertions(+), 62 deletions(-)

diff --git a/rust/Makefile b/rust/Makefile
index 80028738e51d..d938b9e9e0ad 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -28,11 +28,9 @@ always-$(CONFIG_RUST) += exports_bindings_generated.h exports_kernel_generated.h
 always-$(CONFIG_RUST) += uapi/uapi_generated.rs
 obj-$(CONFIG_RUST) += uapi.o
 
-ifdef CONFIG_RUST_BUILD_ASSERT_ALLOW
-obj-$(CONFIG_RUST) += build_error.o
-else
-always-$(CONFIG_RUST) += build_error.o
-endif
+obj-$(CONFIG_RUST) += const_eval_select.o
+always-$(CONFIG_RUST) += libconst_eval_select.rmeta
+always-$(CONFIG_RUST) += exports_const_eval_select_generated.h
 
 obj-$(CONFIG_RUST) += exports.o
 
@@ -280,7 +278,7 @@ rustdoc-pin_init: $(src)/pin-init/src/lib.rs rustdoc-pin_init_internal \
 
 rustdoc-kernel: private is-kernel-object := y
 rustdoc-kernel: private rustc_target_flags = --extern ffi --extern pin_init \
-    --extern build_error --extern macros \
+    --extern const_eval_select --extern macros \
     --extern bindings --extern uapi \
     --extern zerocopy --extern zerocopy_derive
 rustdoc-kernel: $(src)/kernel/lib.rs rustdoc-core rustdoc-ffi rustdoc-macros \
@@ -307,7 +305,8 @@ rusttestlib-zerocopy: private rustc_target_flags = $(zerocopy-flags)
 rusttestlib-zerocopy: $(src)/zerocopy/src/lib.rs FORCE
 	+$(call if_changed,rustc_test_library)
 
-rusttestlib-build_error: $(src)/build_error.rs FORCE
+rusttestlib-const_eval_select: private rustc_target_flags = --cfg const_eval
+rusttestlib-const_eval_select: $(src)/const_eval_select.rs FORCE
 	+$(call if_changed,rustc_test_library)
 
 rusttestlib-ffi: $(src)/ffi.rs FORCE
@@ -352,12 +351,12 @@ rusttestlib-pin_init: $(src)/pin-init/src/lib.rs rusttestlib-macros \
 	+$(call if_changed,rustc_test_library)
 
 rusttestlib-kernel: private rustc_target_flags = --extern ffi \
-    --extern build_error --extern macros --extern pin_init \
+    --extern const_eval_select --extern macros --extern pin_init \
     --extern bindings --extern uapi \
     --extern zerocopy=$(objtree)/$(obj)/test/libzerocopy.rlib \
     --extern zerocopy_derive=$(objtree)/$(obj)/test/$(libzerocopy_derive_name)
 rusttestlib-kernel: $(src)/kernel/lib.rs rusttestlib-bindings rusttestlib-uapi \
-    rusttestlib-build_error rusttestlib-pin_init $(obj)/$(libmacros_name) \
+    rusttestlib-const_eval_select rusttestlib-pin_init $(obj)/$(libmacros_name) \
     $(obj)/bindings.o rusttestlib-zerocopy rusttestlib-zerocopy_derive FORCE
 	+$(call if_changed,rustc_test_library)
 
@@ -390,7 +389,7 @@ quiet_cmd_rustdoc_test_kernel = RUSTDOC TK $<
 	OBJTREE=$(abspath $(objtree)) \
 	$(RUSTDOC) --test $(filter-out --remap-path-scope=%,$(rust_flags)) \
 		-L$(objtree)/$(obj) --extern ffi --extern pin_init \
-		--extern kernel --extern build_error --extern macros \
+		--extern kernel --extern const_eval_select --extern macros \
 		--extern bindings --extern uapi \
 		--extern zerocopy --extern zerocopy_derive \
 		--no-run --crate-name kernel -Zunstable-options \
@@ -577,6 +576,9 @@ $(obj)/exports_helpers_generated.h: $(obj)/helpers/helpers.o FORCE
 $(obj)/exports_bindings_generated.h: $(obj)/bindings.o FORCE
 	$(call if_changed,exports)
 
+$(obj)/exports_const_eval_select_generated.h: $(obj)/const_eval_select.o FORCE
+	$(call if_changed,exports)
+
 $(obj)/exports_kernel_generated.h: $(obj)/kernel.o FORCE
 	$(call if_changed,exports)
 
@@ -636,18 +638,22 @@ $(obj)/$(libpin_init_internal_name): $(src)/pin-init/internal/src/lib.rs \
 
 # `rustc` requires `-Zunstable-options` to use custom target specifications
 # since Rust 1.95.0 (https://github.com/rust-lang/rust/pull/151534).
-quiet_cmd_rustc_library = $(if $(skip_clippy),RUSTC,$(RUSTC_OR_CLIPPY_QUIET)) L $@
-      cmd_rustc_library = \
+rustc_library_common = \
 	$(rustc_target_envs) \
 	OBJTREE=$(abspath $(objtree)) \
 	$(if $(skip_clippy),$(RUSTC),$(RUSTC_OR_CLIPPY)) \
 		$(filter-out $(skip_flags),$(rust_flags)) $(rustc_target_flags) \
-		--emit=dep-info=$(depfile) --emit=$(if $(link_helper),llvm-bc=$(patsubst %.o,%.bc,$@),obj=$@) \
-		--emit=metadata=$(dir $@)$(patsubst %.o,lib%.rmeta,$(notdir $@)) \
+		--emit=dep-info=$(depfile) \
 		--crate-type rlib -L$(objtree)/$(obj) \
-		--crate-name $(patsubst %.o,%,$(notdir $@)) $< \
 		--sysroot=/dev/null \
-		-Zunstable-options \
+		-Zunstable-options
+
+quiet_cmd_rustc_library = $(if $(skip_clippy),RUSTC,$(RUSTC_OR_CLIPPY_QUIET)) L $@
+      cmd_rustc_library = \
+	$(rustc_library_common) \
+	--emit=$(if $(link_helper),llvm-bc=$(patsubst %.o,%.bc,$@),obj=$@) \
+	$(if $(skip_rmeta),,--emit=metadata=$(dir $@)$(patsubst %.o,lib%.rmeta,$(notdir $@))) \
+	--crate-name $(patsubst %.o,%,$(notdir $@)) $< \
 	$(if $(link_helper),;$(LLVM_LINK) --internalize --suppress-warnings $(patsubst %.o,%.bc,$@) \
 		$(obj)/helpers/helpers$(if $(part-of-module),_module).bc -o $(patsubst %.o,%.m.bc,$@); \
 		$(CC) $(CLANG_FLAGS) $(filter-out $(CC_FLAGS_LTO),$(KBUILD_CFLAGS) $(modkern_cflags)) \
@@ -656,6 +662,15 @@ quiet_cmd_rustc_library = $(if $(skip_clippy),RUSTC,$(RUSTC_OR_CLIPPY_QUIET)) L
 	$(if $(rustc_objcopy),;$(OBJCOPY) $(rustc_objcopy) $@) \
 	$(cmd_objtool)
 
+# `--emit=obj=/dev/null` is needed to avoid rustc complaining about
+# "missing optimized MIR for an item" on dependent crates.
+quiet_cmd_rustc_rmeta = $(if $(skip_clippy),RUSTC,$(RUSTC_OR_CLIPPY_QUIET)) M $@
+      cmd_rustc_rmeta = \
+	$(rustc_library_common) \
+	--emit=obj=/dev/null \
+	--emit=metadata=$@ \
+	--crate-name $(patsubst lib%.rmeta,%,$(notdir $@)) $<
+
 rust-analyzer:
 	$(Q)MAKEFLAGS= $(srctree)/scripts/generate_rust_analyzer.py \
 		--cfgs='core=$(core-cfgs)' $(core-edition) \
@@ -666,6 +681,7 @@ rust-analyzer:
 		--cfgs='zerocopy_derive=$(zerocopy_derive-cfgs)' \
 		--cfgs='pin_init_internal=$(pin_init_internal-cfgs)' \
 		--cfgs='pin_init=$(pin_init-cfgs)' \
+		--cfgs='const_eval_select=const_eval' \
 		--envs='zerocopy=$(zerocopy-envs)' \
 		$(realpath $(srctree)) $(realpath $(objtree)) \
 		$(rustc_sysroot) $(RUST_LIB_SRC) $(if $(KBUILD_EXTMOD),$(srcroot)) \
@@ -755,11 +771,17 @@ $(obj)/pin_init.o: $(src)/pin-init/src/lib.rs $(obj)/compiler_builtins.o \
     $(obj)/$(libpin_init_internal_name) $(obj)/$(libmacros_name) FORCE
 	+$(call if_changed_rule,rustc_library)
 
-# Even if normally `build_error` is not a kernel object, it should still be
+# Even though `libconst_eval_select.rmeta` is not a kernel object, it should still be
 # treated as such so that we pass the same flags. Otherwise, for instance,
 # `rustc` will complain about missing sanitizer flags causing an ABI mismatch.
-$(obj)/build_error.o: private is-kernel-object := y
-$(obj)/build_error.o: $(src)/build_error.rs $(obj)/compiler_builtins.o FORCE
+$(obj)/libconst_eval_select.rmeta: private is-kernel-object := y
+$(obj)/libconst_eval_select.rmeta: private rustc_target_flags = --cfg=const_eval
+$(obj)/libconst_eval_select.rmeta: $(src)/const_eval_select.rs $(obj)/compiler_builtins.o FORCE
+	+$(call if_changed_dep,rustc_rmeta)
+
+$(obj)/const_eval_select.o: private skip_rmeta = 1
+$(obj)/const_eval_select.o: $(src)/const_eval_select.rs $(obj)/compiler_builtins.o \
+    $(obj)/libconst_eval_select.rmeta FORCE
 	+$(call if_changed_rule,rustc_library)
 
 $(obj)/ffi.o: private skip_gendwarfksyms = 1
@@ -783,9 +805,9 @@ $(obj)/uapi.o: $(src)/uapi/lib.rs \
 	+$(call if_changed_rule,rustc_library)
 
 $(obj)/kernel.o: private rustc_target_flags = --extern ffi --extern pin_init \
-    --extern build_error --extern macros --extern bindings --extern uapi \
+    --extern const_eval_select --extern macros --extern bindings --extern uapi \
     --extern zerocopy --extern zerocopy_derive
-$(obj)/kernel.o: $(src)/kernel/lib.rs $(obj)/build_error.o $(obj)/pin_init.o \
+$(obj)/kernel.o: $(src)/kernel/lib.rs $(obj)/const_eval_select.o $(obj)/pin_init.o \
     $(obj)/$(libmacros_name) $(obj)/bindings.o $(obj)/uapi.o \
     $(obj)/zerocopy.o $(obj)/$(libzerocopy_derive_name) FORCE
 	+$(call if_changed_rule,rustc_library)
diff --git a/rust/build_error.rs b/rust/build_error.rs
deleted file mode 100644
index fa24eeef9929..000000000000
--- a/rust/build_error.rs
+++ /dev/null
@@ -1,31 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-
-//! Build-time error.
-//!
-//! This crate provides a [const function][const-functions] `build_error`, which will panic in
-//! compile-time if executed in [const context][const-context], and will cause a build error
-//! if not executed at compile time and the optimizer does not optimise away the call.
-//!
-//! It is used by `build_assert!` in the kernel crate, allowing checking of
-//! conditions that could be checked statically, but could not be enforced in
-//! Rust yet (e.g. perform some checks in [const functions][const-functions], but those
-//! functions could still be called in the runtime).
-//!
-//! For details on constant evaluation in Rust, please see the [Reference][const-eval].
-//!
-//! [const-eval]: https://doc.rust-lang.org/reference/const_eval.html
-//! [const-functions]: https://doc.rust-lang.org/reference/const_eval.html#const-functions
-//! [const-context]: https://doc.rust-lang.org/reference/const_eval.html#const-context
-
-#![no_std]
-
-/// Panics if executed in [const context][const-context], or triggers a build error if not.
-///
-/// [const-context]: https://doc.rust-lang.org/reference/const_eval.html#const-context
-#[inline(never)]
-#[cold]
-#[export_name = "rust_build_error"]
-#[track_caller]
-pub const fn build_error(msg: &'static str) -> ! {
-    panic!("{}", msg);
-}
diff --git a/rust/const_eval_select.rs b/rust/const_eval_select.rs
new file mode 100644
index 000000000000..fb0670a8d925
--- /dev/null
+++ b/rust/const_eval_select.rs
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Functions that behave differently between const evaluation and runtime.
+//!
+//! This crate serves the same purpose as the `const_eval_select` Rust compiler intrinsic, but
+//! implemented using linking tricks.
+//!
+//! For details on constant evaluation in Rust, please see the [Reference][const-eval].
+//!
+//! [const-eval]: https://doc.rust-lang.org/reference/const_eval.html
+
+#![no_std]
+
+/// Panics if executed in [const context][const-context], or triggers a build error if not.
+///
+/// This will trigger a build error if the optimizer does not optimise away the call.
+///
+/// It is used by `build_assert!` in the kernel crate, allowing checking of
+/// conditions that could be checked statically, but could not be enforced in
+/// Rust yet (e.g. perform some checks in [const functions][const-functions], but those
+/// functions could still be called in the runtime).
+///
+/// [const-context]: https://doc.rust-lang.org/reference/const_eval.html#const-context
+/// [const-functions]: https://doc.rust-lang.org/reference/const_eval.html#const-functions
+#[cfg(any(const_eval, CONFIG_RUST_BUILD_ASSERT_ALLOW))]
+#[inline(never)]
+#[cold]
+#[export_name = "rust_build_error"]
+#[track_caller]
+pub const fn build_error(msg: &'static str) -> ! {
+    panic!("{}", msg);
+}
diff --git a/rust/exports.c b/rust/exports.c
index 1b52460b0f4e..47aacc1f817b 100644
--- a/rust/exports.c
+++ b/rust/exports.c
@@ -17,13 +17,9 @@
 
 #include "exports_core_generated.h"
 #include "exports_bindings_generated.h"
+#include "exports_const_eval_select_generated.h"
 #include "exports_kernel_generated.h"
 
 #ifndef CONFIG_RUST_INLINE_HELPERS
 #include "exports_helpers_generated.h"
 #endif
-
-// For modules using `rust/build_error.rs`.
-#ifdef CONFIG_RUST_BUILD_ASSERT_ALLOW
-EXPORT_SYMBOL_RUST_GPL(rust_build_error);
-#endif
diff --git a/rust/kernel/build_assert.rs b/rust/kernel/build_assert.rs
index c3acb9b68a65..f7f44e381cd8 100644
--- a/rust/kernel/build_assert.rs
+++ b/rust/kernel/build_assert.rs
@@ -70,7 +70,7 @@
 };
 
 #[doc(hidden)]
-pub use build_error::build_error as build_error_fn;
+pub use const_eval_select::build_error as build_error_fn;
 
 /// Static assert (i.e. compile-time assert).
 ///
diff --git a/scripts/generate_rust_analyzer.py b/scripts/generate_rust_analyzer.py
index dc1219736f77..ef7180a797ec 100755
--- a/scripts/generate_rust_analyzer.py
+++ b/scripts/generate_rust_analyzer.py
@@ -258,9 +258,9 @@ def generate_crates(
         [std, proc_macro, proc_macro2, quote, syn],
     )
 
-    build_error = append_crate(
-        "build_error",
-        srctree / "rust" / "build_error.rs",
+    const_eval_select = append_crate(
+        "const_eval_select",
+        srctree / "rust" / "const_eval_select.rs",
         [core, compiler_builtins],
     )
 
@@ -316,7 +316,7 @@ def generate_crates(
     bindings = append_crate_with_generated("bindings", [core, ffi, pin_init])
     uapi = append_crate_with_generated("uapi", [core, ffi, pin_init])
     kernel = append_crate_with_generated(
-        "kernel", [core, macros, build_error, pin_init, ffi, bindings, uapi, zerocopy, zerocopy_derive]
+        "kernel", [core, macros, const_eval_select, pin_init, ffi, bindings, uapi, zerocopy, zerocopy_derive]
     )
 
     scripts = srctree / "scripts"

-- 
2.56.1

