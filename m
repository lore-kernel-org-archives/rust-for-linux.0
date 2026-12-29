Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798554588;
	b=cGXnH5gHPr+JuwE7AmmGOeGIlKgMXlBHUVPXez4dYQ50BIWek21U5VlsR5THNp9Y9Wl/
	 hmFTrO35P7KYEWbbI9nWJZFLEZ4mklHvV8bVN/th2pxC0iqlnbJKzt4BsH6p8VixW4qYe
	 aGGSRHZiwE41iUWa5xbfwjTdbwQyjheTycp6rppvZbPmWhjQKSL9J3I8qUrN1rJ7B1fYa
	 n95NnBhJcKX+h/0WI+BMtpP3YRQjVRYG+kxUrS7XXSNs46xCaplSAlEFFYMqg1nb7qWJc
	 W/Q/PzylFfM5+j8QLDxi0sKXq1UV1CTEdgeyvMVGbIuFAd3fO2tYqRczPH094/914ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554588;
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
	bh=zPHRubgKcaINcNR+7sW3Rjwo/PeDMD5WlmJBDmJl73I=;
	b=iOxCaMZ08iNIcQ2tLNfsfQsER6PRSWHbtJMhJ8TCMnmm5TRlWMQDiTIt7URN5c9NmZAH
	 K5cCl9yMmUOILqzznwRMyHM0WIaMC7D2S/ILQ0clqx3CuPMX6kGgEY2JpmBiH8HE9yHui
	 wYmLN2VyvcdZAhz1s50seygO5H4Rsf1MyeIGS6l0eMYiYBI3I9Kvc1DRU5n6/p/KdPGGM
	 QeR5zkXmPKcsh8p7Ajv1auK7NiwZthifSk0iFWRfCcgcR5OrM1BmabHpmU9NeKj9+6/Av
	 TmmDLZTIECtxJf7TlW+K0AQ6vbRROY/AaFYE5BC04qGoA2TA3lU0V4PdyAFtddPV/8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b="RZBh/Jmn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.196.131
Received: from LO3P265CU004.outbound.protection.outlook.com (mail-uksouthazon11020131.outbound.protection.outlook.com [52.101.196.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F801606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 14:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F801606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=RZBh/Jmn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YTwKxL0PMKOj5h0c3zQnMrnHwdG8SAagfOlGX2y142BuEq90d865gB6hIevDpqwtcfbGztUcSDaxchwhwg3KMqQ4S3DbyHxmTzO7zqt/WWNuycx5ccXvy4URUnQ9J08V6sLvvlOoZGvNgKZbtenFl6fcjH9rvqvPbvqCJ3sFqo5lQTtMnVNWPMulesfSdm4OwE8tFmj0Zz/y6VNBKHWyBTySb3yY8fVEKA0TRU4TZObYLMi/bdxKdHnKAsaMowQKoO/JQCbTW+yriyEs6Uncs9ecoD70nlnuC1LH4q9W/nAxircTn9oXJUn7+jZ5GOrbvFx9P6fYqX4sGMc0Gr2bmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zPHRubgKcaINcNR+7sW3Rjwo/PeDMD5WlmJBDmJl73I=;
 b=byUwCdwoJ47baYdl3N7oO4N7hCWxv8/xJO2voIAZeQCq+8WS+EuXXjv6Zg8GANIf2En6A1ZagHxSm4KpaCDeSaWVyWz/l21/XBK7uDbH1tTm5Ap4txzMyLaqusDjgdLAruDU+Jl4jEwKK/GCueWfcPiSHU9Eu05NsMqn12OO3ctn6DBw68fcmIwQSZ1YRYfa+xJRMhiSV9LPESR98pvCN0wHxyfMNHTHchdRprX5xuuVLOIcJfLJ5Gp7lJ7dmfF7xF9VaIrnlRw2O078LAZux1GctuNoEx7ziV0oSPQWCG5ix4RheY5WEuZa6aRm7Qw1fwrfK7fnXE0E2HqoxM+QRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zPHRubgKcaINcNR+7sW3Rjwo/PeDMD5WlmJBDmJl73I=;
 b=RZBh/Jmny0MBemgcSKIPsm7903Ox4jIqWAQn2/xoNxXklyoUyb4WEehEpGbOSzbJZIQc48mwdXJcl6SNHUwJ5CibDEd74E4M7QR9edH7KP1HoYt3gXHsGWlodCcDrJaCJdEqZ7bb/iGfSGxU/bLeStvUgvdmxrbwaqfe6Y2pr/Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1dd::12)
 by LOAP265MB8404.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:475::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 14:29:43 +0000
Received: from LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa]) by LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 ([fe80::2c75:3e95:64e4:65fa%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 14:29:43 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 14:29:42 +0000
Message-Id: <DNXAE0RE2LMS.22PNZD62J0LNY@garyguo.net>
To: "Georgios Androutsopoulos" <georgeandrout13@gmail.com>,
 <gregkh@linuxfoundation.org>, <rafael@kernel.org>, <dakr@kernel.org>,
 <johan@kernel.org>, <ojeda@kernel.org>
Cc: <david.m.ertman@intel.com>, <ira.weiny@kernel.org>, <leon@kernel.org>,
 <boqun@kernel.org>, <gary@garyguo.net>, <bjorn3_gh@protonmail.com>,
 <lossin@kernel.org>, <a.hindborg@kernel.org>, <aliceryhl@google.com>,
 <tmgross@umich.edu>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <acourbot@nvidia.com>, <work@onurozkan.dev>, <driver-core@lists.linux.dev>,
 <rust-for-linux@vger.kernel.org>
Subject: Re: [PATCH] rust: auxiliary: require static device names
From: "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0
References: <20261228161909.2188531-1-georgeandrout13@gmail.com>
In-Reply-To: <20261228161909.2188531-1-georgeandrout13@gmail.com>
X-ClientProxiedBy: LO6P123CA0027.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:313::19) To LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:1dd::12)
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
X-MS-TrafficTypeDiagnostic: LO0P265MB4041:EE_|LOAP265MB8404:EE_
X-MS-Office365-Filtering-Correlation-Id: b450bf16-c385-4e42-7f2f-08df65b82e36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|376014|7416014|1800799024|366016|10070799003|56012099006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cdUPD72yaRZZYUwJf5lVOGG4TNN2J+0XExqQnl25qzk2FbaHggR8qsCMRq4PoG8UAfIgkQPXFvOuo7bG8iRtIEsXr3/97mNHqHs1E5/hIOZ5alE9fXpKB5qb+xW8ShxX6thTgR8HcjJgwXeWNGSzccew7Zs06eXnTgnT91DXgIIjH9pzVkZzK4hzN8k2Ar/3pBvhtfpRc7rJGe9wk/wT5LF4D46fIAu2wmIuQgTZHMAmGZwta3Tr/u/XG4iQVz7ZzVG6lZHgBSEeURQ1cKslOk82nNENOyBtLKmkOFLRwXOySiLk+/fKArous7AH00xsway1Fxswq2p53/OW243oMAB/FPmNrWSQ1XFkaI2fCk5ASmLU26OqwTDkuKGJ92JRrZ0BQZOXB01kYgaWzdNHILFt6aHiKBiRttz4mzI2WCHUJdhmqdCc90gUetLWB7XkmXSPw7cF0npK6Y+yg6h/3oBM3aQpba+aAdqKpAUDlhtpsMtYBdh1qCOBeBbrHBbn2o0TDMUIAVqnd32qMBt+V0G7ai/hAFZw7SWz5rgMzco3tR7RfzdQX0jqeGQ9qab4td4BFmQza8DQpamD7N0EotUYxhX+B63kfqHFylKkt+mV1iN/OIdD6/WSqoh5lkIm
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(376014)(7416014)(1800799024)(366016)(10070799003)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WEY1VjlraHZpbzloc0NJWTBEVnBjZENJUFFtZldjZC9PRTljaUlnMGJiTEpV?=
 =?utf-8?B?WlU3WHRReXp1ZmNHMXVkUDlSS2l5OTNqckNhdDFmeFVINENDQy9BRHBuODhC?=
 =?utf-8?B?ckZpOWdkayt0eC9HWDBzYlhxOWFtcnFuOFlBNWdma3ZwNHF0elRJSXVJYkND?=
 =?utf-8?B?RWcyZlBkUkRiMjR0VFFSazZnblRmd1hpN0ppTUtBN2Nnb0YyT1NBOUlIR3M2?=
 =?utf-8?B?cElMa00zeVdLZS9qdTlFSU1GQ1M4V3dnNUZKQnMwZ29tTXd0TmcwWW1JdGdr?=
 =?utf-8?B?anF0bExMTUs0WEcweDNkOUdKZmdQdWZxUjJSNXRpSzVSTkpwRTFoc3JYU0ts?=
 =?utf-8?B?V25TKzljVjF4S3FPc05WcndOSCs3QlkyL2Jwb2RWQ2tmN0Nwam9wL3hKc0RM?=
 =?utf-8?B?bjlXbE5SYXJJeklJQzlTU25qaDJCVmt3Mm9JRE83VlcyOEUwSzM4YUdFZlc2?=
 =?utf-8?B?bnBFV25Ya1VyaHBVSVZ0K3BicjFZT2kyN1hTSngzcXl0dHN1NEh3TC9rdkU4?=
 =?utf-8?B?ZlJsTHVOYi93bDNMdkVscjBYVm5XK1FVZ2xZbWxhcnBFVi9GNUVNaVduMGFV?=
 =?utf-8?B?cjJZeHBLQ0RxMUREdm9GeE1Xdjlmb0hWNWFtQmpQWE1BbmpGdUs3a1I3STFk?=
 =?utf-8?B?VWxFUGZ2WE1iMEtlcHVva2c2VkYvWXRpOVZQR2tsc01NTVZGYkJEZFc3Rm9q?=
 =?utf-8?B?djRVdy9EL25GZjFqV1o0YnRPbklrNEs1ZHRHM0p5SEpKa2tUOUJ4QUlJQkNz?=
 =?utf-8?B?Ylk4bVpmWTlHTHhNbzFwQzJDVGlqK1pQMFlqS1BCeklmSUYrWWpoNlU5VzJX?=
 =?utf-8?B?K2tjNE5iSG5FTGR1MnZhQ1I2S01XazNySXRPdVhGZm1SRExUVFZWV20zSnVy?=
 =?utf-8?B?V3MxQlVDWFNXWFVzeVZ6azQxdzIxeHRSU25uTlFBNzRjVW5ldlNLU0krU0l0?=
 =?utf-8?B?MkJkUUlZbEdTL3BjdStKNjJSeDN1NUx5ZkpwajFaT09nSk1UQStQcFNUamdm?=
 =?utf-8?B?TmFOamVzT1FlOFY1d0kzMVQyQUNmbCs3TjVWcVFhZmQ0RzRxbXRYTloraVRT?=
 =?utf-8?B?LzU1VjJ2cjVCd0tZeWJzWUJBVEcyZklFRHFNZjBnd2lFZ0pEaHF0OFpYUnll?=
 =?utf-8?B?RVlneEVLZHBLemhNSG93YWJZY290NlhSenN3NWUxRXdpeGRwcnltMGxKSzlq?=
 =?utf-8?B?NHNqRVh0RFlreVJjK2JQSzQvNHQydm9iQ2drZDFIZ09BWG9jWkhVNFlTRHEy?=
 =?utf-8?B?QWp1cXZyWTJvaWNTQjVoeE1rZXhrR0xBeUZCNzdHRk5CR1lnc2VZcEI1S3ls?=
 =?utf-8?B?d3RWZkFBY2ZReXh6c052enlWUERhWFZtTjJGQThOY0Q3dW9RUjZpQ0lCdHE0?=
 =?utf-8?B?QmZWRnZYZGd2K01SaVltTVgzeE9sN0VTVndXYWNrK0R0OVBDVlZLZWpPejFB?=
 =?utf-8?B?akkyV2s2TmNVS0V2TkpwVFJDMFYxc1dGVEtLV2RsTDdEMFRoVzdnUGtFMTRW?=
 =?utf-8?B?MjJWVzhxdVB1WXZCUklKU2ZXQXVlSmErdTdIaSs3a0tBYnFubW1wT1piaFh2?=
 =?utf-8?B?akxMblN2RnY4MUhmZlNNdkNYTnFaZXQ1K2diR1ZicnhZNHZxTGFmSUs1V2Fa?=
 =?utf-8?B?SWJxSnpiTDI2STNkQUhXTTcxZytLR3FGZ2ZpVXJHTUJlcEoraFlOMy8zNlRl?=
 =?utf-8?B?L0dYVnd6TTFVblU5ekRXbnJkUkV4ek16OS81U2dCOFRuMTcwODNyMnJEUkYw?=
 =?utf-8?B?YUJZSVMyeWwwNFFwV21JMXhTelZBdGl5Qi9wNkhCWjRQTmVnV1FHSldHWitF?=
 =?utf-8?B?OThQVUFSakYybDRGbUxjZlVsZ1NtM2xwSTNPcU55Ym5TTDNrRTNlVnN6cVla?=
 =?utf-8?B?K2xmZG9IRTdqQlVhNWVwWWNaMjlvWGo1Q0gxWmtrZFVwOSsraG50TTFWc3Fq?=
 =?utf-8?B?QnVYT2VuWVBjUm4wR3EyM3JybjNpRHhERGYrNXNUVlFpYUc2OUg2UDcrTUR6?=
 =?utf-8?B?OG10QzhMY3BhMVN5ZjhGMEFTOTdVZlRnWWtvT1RYdncyMXc3b2VIU3pzMHN5?=
 =?utf-8?B?R09CVW1NUy9KV3VaREllbklPUGt1N084TzhNWERFcFA0VU1uMFlkaHhaa1FR?=
 =?utf-8?B?TDFwN01UUWlzYklzcVY5eG5qQlZQUk5BRGl2YVRzY3NIaEQwUEN1bnlhdEd1?=
 =?utf-8?B?QXZDSXlraUhIWHJlRlN0R1U1WG4rc1cxeVpnVEZQQlMwT2RMdXY3VUpvOG52?=
 =?utf-8?B?VEt4TEV0YWhiY1JUZzFObVdwdis1MG1JYlFKTGwrRUVHaTFDeWZ5d21RcGxz?=
 =?utf-8?B?NDFGQmVsUXRSa2E5bU9QNll5VEQ2LzRtWGZBV3pINXoxRWNWcnE0QT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: b450bf16-c385-4e42-7f2f-08df65b82e36
X-MS-Exchange-CrossTenant-AuthSource: LO0P265MB4041.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:29:43.4619
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PBV45GX5nZWuPP+IXWTWFVD9OX0VgvpTIN3V2BOHnju8lTW7ZMmcuTdojC6Yp47w9IXrA07hwq7ZdHU41Jn7fw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOAP265MB8404

On Mon Dec 28, 2026 at 4:19 PM GMT, Georgios Androutsopoulos wrote:
> The auxiliary device registration stores the name pointer directly
> in struct auxiliary_device without copying the string.
>
> Registration does not retain the lifetime of the supplied name,
> allowing the caller to free the string while the auxiliary device
> is still registered. This leaves a dangling pointer in
> struct auxiliary_device.
>
> The auxiliary bus expects the name to outlive the device, as
> described in [1].
>
> Require a 'static lifetime for the name in both Registration::new()
> and Registration::new_with_lt().
>
> [1] https://lore.kernel.org/r/20261013192935.2243291-2-sathyanarayanan.ku=
ppuswamy@linux.intel.com
>
> Fixes: 0d1803d25f8c ("rust: auxiliary: add auxiliary registration")
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
>  rust/kernel/auxiliary.rs | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
> index 901a06c55c30..deb269c45d2d 100644
> --- a/rust/kernel/auxiliary.rs
> +++ b/rust/kernel/auxiliary.rs
> @@ -470,7 +470,7 @@ impl<'a, F: ForLt> Registration<'a, F>
>      /// If the registration data is `'static`, use the safe [`Registrati=
on::new()`] instead.
>      pub unsafe fn new_with_lt<E>(
>          parent: &'a device::Device<device::Bound>,
> -        name: &CStr,
> +        name: &'static CStr,

Why not just &'a CStr?

Best,
Gary

>          id: u32,
>          modname: &CStr,
>          data: impl PinInit<F::Of<'a>, E>,
> @@ -496,6 +496,7 @@ pub unsafe fn new_with_lt<E>(
>          let adev =3D boxed.get();
> =20
>          // SAFETY: It's safe to set the fields of `struct auxiliary_devi=
ce` on initialization.
> +        // The name has a static lifetime, as required by the auxiliary =
bus.
>          unsafe {
>              (*adev).dev.parent =3D parent.as_raw();
>              (*adev).dev.release =3D Some(Device::release);
> @@ -549,7 +550,7 @@ pub unsafe fn new_with_lt<E>(
>      /// borrowed references.
>      pub fn new<E>(
>          parent: &'a device::Device<device::Bound>,
> -        name: &CStr,
> +        name: &'static CStr,
>          id: u32,
>          modname: &CStr,
>          data: impl PinInit<F::Of<'a>, E>,


