Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322310;
	b=3BS+BObqER0NDKCM1Nb/Weaus5Zapgedg4m786zeIYpWyw0xFJ7hdR34+LxsAPbhVeM/
	 oOf0oeO1T/8PrjC2YsBIfTt6Hc9h6qq733ri7snU3hAtNcfu/Kn1xYLaLCM+CV9nLLZno
	 CuYfRL0GUs+z07gT3M1+0iu1bqUajVzzJ4R20ysCBgjArBDgU9WG7+HnVRel8qfxKjt1M
	 b1DArp+ae2EpQjZH7o2mStjKhyxz7UB8CmSzkj2XVrwlH5q8aCzKPuMORjrjozTcnXK5o
	 3gfPwE6BZHmovGEsIssFgeoaVQbrbwhuOBJVgAlhbWGnyf02Hq/yXMiQ8OGoZlR9Esw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322310;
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
	bh=0vNA1CXMMMgg9mVmG6CIi9oUL4OjI7vI1NDJ1D0phPM=;
	b=YkJNVHtLa34PoRLKsucZcy0201+2WXjKbX4ep2/9mSzkbGJrURh7jdKF4t9HIGZMcM68
	 tOXjNUfEzClt2I6uNXzUHKL++B5P0/qADoj6dtxFWm+oZUfbWQJPW5dxmsQvNS7uIu6Ou
	 FmRoNrV2sBWit+7KExMXZ++LRxEoDjZcyPetaLcbdSTGKRwv81Xc8/x5ZoJZJdTdU5kyA
	 TghOGwOGyfnJsZ91b9L+1hUPLxsURnvxuYsXawqxRzzwAVJqHm5c4VZGpQK/vreptdDka
	 80xfxJW2GOjfdACLMEP/yJG/BiTQJVsRNOJw6xlkwaRgn+kPyoRe5xB422ZuWBHec1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=vMS6dT1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.130
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022130.outbound.protection.outlook.com [52.101.96.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BFE606A333;
	Thu,  3 Dec 2026 18:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BFE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=vMS6dT1a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9zb933HJZusN7QRLaj7RXDOjNWVV/0crjyQ1Y47ItJzx3VSogT3UHSIewZCWnCiaWDJKIeM3jIqsDJPNTUohpeeBs00A6lu1Jf8DwXiwSA0P6lcs/6ghP/9zrwPysrC7V/GmP0xaD7GfdyjNsOe9LY072gkcwSkgoqJ/2SvYz4oC5lVQMb3iQlU2DIZGPAM/UrtxAzE/h9vRbzFzVqKFPZE8iyog0bQQIAGTCOB7i9Ui9/l8dR31lUKnuMU31Kdu1KcFmfAX0EcISi7+e2FUTjO6ldBNL5e6gSjcTrS7gB2Q6faCa0vRVKl0UMVIJx5UQ/3C81i61Q4bQqV5+d0nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0vNA1CXMMMgg9mVmG6CIi9oUL4OjI7vI1NDJ1D0phPM=;
 b=B58J0XZnui6nqVGZw2A+F4Tz7ZePGzPomn0mRqvpCmiqr57mAdC47LOoaRNanb7NgSbVMpnCllxXZ27m4Qu3QoxcPz0YrMfCDiavM3AesE3R0RT/S51UQFmFLFnze7HvPNNGk/QqXwbnefkju6QoIlPyUIIgygDJvDmzsOFK/E/H2wzcBRNfgkrmxerZ+RYsgxndE8f4bbZuCumiv9xpX1QX5wzKDyPFWfKqywWq3VlX6lW6PPQBOvY98t2Mho4v2qZa8AjqY5xfKIwgbda3aw7XDYfaEsMUbRBeJqFeeFb6w0LuxTP8ej6YWqHaoaTXPG/lY2CqBK47dwQz3KIMsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0vNA1CXMMMgg9mVmG6CIi9oUL4OjI7vI1NDJ1D0phPM=;
 b=vMS6dT1aZ5TSkMFddgx9lPHS0I3KkrBY/hAouh878zJ7+dlKL5MVbhwaSaEivv0hU3UUWPTsbsL9XHDEgyxfynKVyCejXgALuPaRtuTGMcuR8udKVsLfnHsvkWyUGSbxsM0VelE+zuRAHppB7Y7bxiRTqczxjDUmG8VqCFxSTCo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6909.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:25:04 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:25:04 +0000
From: Gary Guo <gary@garyguo.net>
Date: Thu, 03 Dec 2026 18:24:43 +0000
Subject: [PATCH v3 2/2] rust: const_eval: add `#[const_only]` attribute
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-cv-v3-2-bf8bfa2593cf@garyguo.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796322302; l=5557;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=cTnX3hJ7dtRfotv+iWr7wzgTr2+73bhEKud1U+bwBcY=;
 b=CD/8U/O0dBeDzXdz7yYHA4D36lKOkGiqJO/F1pJUcmQS1VgZPsDPHE6GyntZNm/IQaUf8Oeh9
 x6uzAyyaY2GDXRazIwfGQjGdOMPkFjoamGzkwn5ZKecqmt01fKpGagH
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
X-MS-Office365-Filtering-Correlation-Id: d5cdb6c9-8cfb-4887-daad-08df516abfd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|10070799003|23010399003|18002099003|22082099003|921020|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261022115727099003|261102130727099003|261022105027099003|261022113327099003|261021135927099003|261021130227099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	84JrNHDnctaYv80O3DSg/79SSSi8yBUt/JYaTJG2QxugwbGAMKRXNGa7iUxvevtg8vut0XPRwBHmuJjzJUdbd/cqIgvf9Sg49OTyJiHpQHbL4Rw7JsdrPuJPM9VeQBfHri7BVxfmryciSb1dyUqBDKRYExUwvYV4k/1Sc86zv9Pv4NFVBqQULMgTjWJCIKcDUzc1bYwCIRMUb7fquARvn2UTcFCtjv5TT+Is6Sh+PqMr/sN2Dc96ly8gNpx7sQVG8lL3LXNVFhpCsfvnEiBQAzadR04sN0fvFTt+eUlW5Vi/xamZU8JeH3H2ZKkqUIA+TZI8GQjv5aT/0by9ulC3gABuaK6nOrikyzCbbNVMVNCGaKXDP2ojspZXUZKVmT5+PCMVP5LdKH3wkr6UJzEiLXQgJnG7VihYq5TrzH4F7Wo9ZvcvLfF5bmaBA2M9kI9ALvalfS6wzNVY2TIF4Yj9hGn/DZ62abOrvnKT7QOk+VazWsO903iy00eeXA6reJFPlkootSiGtvdw+B94jmFKeJ6vmQTWgg0QqaBgZvuBGirXLP9DnZdnV1lkUS4hQKNUEmDq0sVS5rxf4mXwgBgNn41rjlacqc57OZ/yfVluXwdBU/TmPz6wqquq5wpWKG1FLVxjxPepVcfmESWdbpbgg2tw9Mwk1oDoJ3vR/4RBn4QQuAMjhOL2bl7I5hM+OM3c1CIIgIfQU+kfaSfOt7SXfw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(10070799003)(23010399003)(18002099003)(22082099003)(921020)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022115727099003)(261102130727099003)(261022105027099003)(261022113327099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(5023799004)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rm9OYkFic3ltbjFTaHNBcUJXZkpBVHAyYWlpL2VXS2FHd04yNDdvaThmUm5p?=
 =?utf-8?B?M3ptY3VDVUwxZmRzY3ByRWRWRThBbFMwejQ1bWhCTkNtdExIYzFtdkk0c1Zk?=
 =?utf-8?B?a0p1UG9XWVhRM213SnBMVmp4ZkQvaWxtNXpWang4eW1zUnN0TDFMOTRQRGZr?=
 =?utf-8?B?T0NYZXNmMXY0LzRIZ01nT0VOcEl3THA3bWNydDNtWU1wcERuMjJtNmY2b1Rw?=
 =?utf-8?B?QTNuZVJ4RVN5NEpQc1JUWFczbXJleVdDNzlPS21nNmtjaEphQjQ4SjVNdGN3?=
 =?utf-8?B?VzFkbjFIdlR2WlY5Kys2UFdDOC9uN1lzTmYvRnZ4ZzZWVjB1eE92YzFoaDlp?=
 =?utf-8?B?SGdoTUNjTnNBRk51cGpsMmR5czBnVWVkUFprTjljUUo5VUx1bzFVdXdpNE5N?=
 =?utf-8?B?NVdoL1YwSjNrNVRVQWRqaGtCTlkzNThrZWhYSGZhYitJWXJGZ3I1Q3VHZzB4?=
 =?utf-8?B?ZlkxanZpN0Q4NkdBbUxiWGowZFJtRW01Yzl5WXpXU0VRVHNXd29qdEcxQkdn?=
 =?utf-8?B?Sm9pQVNwYXVhYXVXZGUrcGFjWmhLZkd6eFFwaUY1bnZFUS9tTXVGSlI1ZHBv?=
 =?utf-8?B?WXBPbmN4bVlsbWVWdjJFQ1BNWWh6VktZdm4xVVZzeEExWGZkbTBGQ1VjT3RW?=
 =?utf-8?B?SFBNa2cwdWNOY3gyZ1ducTdBdnNiRzZmWjJWbDBWMHRFRDl5UFhtK3MxdlFI?=
 =?utf-8?B?RjZvWFZrZ2RmbHBMQ3IrTzZ5ZXNVRU9IUHNCbjVXdmpnTkJvZTg3L3MzamRr?=
 =?utf-8?B?d2syS0xaV1NLemVSL2VaOTVaQjVYZW9QejFHVnFESkcrNHFPajMvbi9jaW9S?=
 =?utf-8?B?S0M1YS85VytzVTFGcWV5bVl4VDBCRitydXlvajNuT1V5dG9yc3dqRW5QSkhQ?=
 =?utf-8?B?blVkcnVYSk5USk1YQnpaM1RaYzJDVU1rcVpBSkJNWDlGREJHMjB5VjU2WVBo?=
 =?utf-8?B?L3ppaVN5RzRNb21NMUpwRkw1bzB2ME02aGtuNytKS2dVY1VJejdrdXlhU2g1?=
 =?utf-8?B?WGt4VWZZM1ZYM3pjbWQ4REdYRG8wVHR3a0xTTEV5b3p3R0Qya3dLNEZlNjNR?=
 =?utf-8?B?SUFFaEtNYVNOd281MDdIY2VCRUErWUlQSWxVSDRMOWRhSEsxS25JK1VIZFJ4?=
 =?utf-8?B?YWxLaUYzeVVRZDduUnpabFhQT3V4bDdZTGxhSmVtbjlxb1E1a0p5SGRzd1Zj?=
 =?utf-8?B?TmpjMWFsNlpoMFRsMXJMbG5HYmNFZ2M4WTZ6TzNQR2k3ejdFbkVRYlZNTlhC?=
 =?utf-8?B?SjZhTnpYc0hOaE1YRXhsYW5FQlo3c2dBbXRkSW5aMXVvUnNUdzNaT1NXQ1dw?=
 =?utf-8?B?MHM1U2JoTHpOekdoTzR3L0pjMG91R3lDRVBCTTI4ZTd3bmtHNjNCQjNISGZy?=
 =?utf-8?B?YS9oZEI5RFIwRzR3L0s4aGY4QWdRUEdTSzVVOFRXM1VNUmJXdVMwWHRLWlFy?=
 =?utf-8?B?NVUwOVpvSnA0YUtTZUZNcGRZUGl6UnpOL1JIL1ozdUErSkhETmsrODdHOXlu?=
 =?utf-8?B?bUtBdTZXUTdEdDJoelZvZUw5VmhuTENYK3V3UERPOFZwd1hDaXJ6d3k5bGtI?=
 =?utf-8?B?NzN1dUtkWXpJNmNneDZGR2I4aHppSWNyaDdGOEEzaDJaUVB4OVBGS0FOTUtC?=
 =?utf-8?B?WVczKzBHZHBDeG1nb3VXYmdReEhIQ0d4SER3QUxILzd2emFIMG9wVi9OSEdi?=
 =?utf-8?B?VmdBM1lBdTk4dkdLdWJISmV5MkdsMjlsVUVsV3dqa0EwT29UU1lONjFZa0Mx?=
 =?utf-8?B?RzhZTnRqR0dHNzBDWGRjd1dKQjloeFBhaGNlS0dSaGxMSFBhelAwNlQ5OVJK?=
 =?utf-8?B?c3g4bkVmMWpDNktzZ0hSTUtBOWlSZFdUZGpHMlArY0taTE5ZakVoQmNSZ0NG?=
 =?utf-8?B?Y1k0dWhobncwa3ZxUmlNb0JDQ2pnRWt1UTI4SkdWRG1uZW1KSzhCWWpyckFT?=
 =?utf-8?B?MlhLcElLZ0JoVFlrYW1hKzhPc0NaYWdzUXorQ3prMXpSRHV5UkhDSXQrMmFs?=
 =?utf-8?B?MkdwS2NobG9qSHZPOCt4emdzVGw3bWd6bHkzVjBnVE8vSTR5RlQxV1hGN200?=
 =?utf-8?B?OXZhVkNWYVlEV3dJaDZ5d0lOVXgzM2xhMml1NllyUjR4ckd4WFlyZ2NGd0h5?=
 =?utf-8?B?aG1ZUWZPeStqbkRiTlptd3Ixa1pmQWxtYVQyVkNqUjR4V1JPS0tscUEvbERT?=
 =?utf-8?B?dFA0NmJIKzJoK0dXTEpkNzlJVlA3QU80eUNEN1NQK0dWblZ6QXN5TFdHZ1FE?=
 =?utf-8?B?czNYWG9tVTRyUzBqK3JicFBHREI1b3lsMzlHbTd6cHE4S0ZsT1ZKZ0JDSXg1?=
 =?utf-8?B?aURhd3EzSVBWcTFRdFdzUXJWZHBNZ25HeEtiVXM4Y0ZZd3ZmRjV2Zz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: d5cdb6c9-8cfb-4887-daad-08df516abfd6
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:25:03.8244
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FqmsYszaKUxip1CGVf6DgTIlu/+rdxn9dsGp71xrR1SqDdWlmoVSHIk4r0M1Mu6TJW/FC98Ly6HETcW1k8dE7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6909

We have a lot of helper const functions which are intended to be used
during const evaluation only and runtime calls should not be generated. Add
a macro to denote this explicitly.

This is similar to C++'s consteval keyword; however, I did not use
`consteval` as the name of the attribute as it fails to capture that
annotated functions *must only* be used in const evaluation.

Convert device_id.rs as an example.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/const_eval_select.rs | 12 ++++++++++++
 rust/kernel/const_eval.rs |  9 +++++++++
 rust/kernel/device_id.rs  |  4 ++++
 rust/kernel/lib.rs        |  1 +
 rust/macros/const_eval.rs | 24 ++++++++++++++++++++++++
 rust/macros/lib.rs        | 23 +++++++++++++++++++++++
 6 files changed, 73 insertions(+)

diff --git a/rust/const_eval_select.rs b/rust/const_eval_select.rs
index fb0670a8d925..b80221347d66 100644
--- a/rust/const_eval_select.rs
+++ b/rust/const_eval_select.rs
@@ -30,3 +30,15 @@
 pub const fn build_error(msg: &'static str) -> ! {
     panic!("{}", msg);
 }
+
+/// Assert that the code is in const evaluation.
+///
+/// Triggers a build error if called at runtime.
+#[cfg(any(const_eval, CONFIG_RUST_BUILD_ASSERT_ALLOW))]
+#[inline(never)]
+#[export_name = "rust_const_eval_called_at_runtime"]
+#[track_caller]
+pub const fn assert_in_const_eval() {
+    #[cfg(not(const_eval))]
+    panic!("#[const_only] function called at runtime");
+}
diff --git a/rust/kernel/const_eval.rs b/rust/kernel/const_eval.rs
new file mode 100644
index 000000000000..78ac1c6480fa
--- /dev/null
+++ b/rust/kernel/const_eval.rs
@@ -0,0 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Utilities for const evaluation.
+
+#[doc(inline)]
+pub use const_eval_select::assert_in_const_eval;
+
+#[doc(inline)]
+pub use macros::const_only;
diff --git a/rust/kernel/device_id.rs b/rust/kernel/device_id.rs
index f0b9cb84e58e..126be49d9ecb 100644
--- a/rust/kernel/device_id.rs
+++ b/rust/kernel/device_id.rs
@@ -10,6 +10,8 @@
     mem::MaybeUninit, //
 };
 
+use crate::const_eval::const_only;
+
 /// Marker trait to indicate a Rust device ID type represents a corresponding C device ID type.
 ///
 /// This is meant to be implemented by buses/subsystems so that they can use [`IdTable`] to
@@ -108,6 +110,7 @@ impl<T: RawDeviceId + RawDeviceIdIndex, U: 'static, const N: usize> IdArray<T, U
     /// Creates a new instance of the array.
     ///
     /// The contents are derived from the given identifiers and context information.
+    #[const_only]
     pub const fn new(ids: [(T, &'static U); N]) -> Self {
         let mut raw_ids = [const { MaybeUninit::<T::RawType>::uninit() }; N];
 
@@ -144,6 +147,7 @@ impl<T: RawDeviceId, const N: usize> IdArray<T, (), N> {
     ///
     /// The contents are derived from the given identifiers and context information.
     /// If the device implements [`RawDeviceIdIndex`], consider using [`IdArray::new`] instead.
+    #[const_only]
     pub const fn new_without_index(ids: [T; N]) -> Self {
         // SAFETY: `T` is layout-wise compatible with `T::RawType`, so is the array of them.
         let raw_ids: [MaybeUninit<T::RawType>; N] = unsafe { crate::mem::transmute(ids) };
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index 482fef8be2e8..d0bc584948e8 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -57,6 +57,7 @@
 pub mod clk;
 #[cfg(CONFIG_CONFIGFS_FS)]
 pub mod configfs;
+pub mod const_eval;
 pub mod cpu;
 #[cfg(CONFIG_CPU_FREQ)]
 pub mod cpufreq;
diff --git a/rust/macros/const_eval.rs b/rust/macros/const_eval.rs
new file mode 100644
index 000000000000..b65d23c9e420
--- /dev/null
+++ b/rust/macros/const_eval.rs
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: GPL-2.0
+
+use proc_macro2::TokenStream;
+use quote::ToTokens;
+use syn::{
+    parse_quote,
+    ItemFn, //
+};
+
+pub(crate) fn const_only(mut input: ItemFn) -> TokenStream {
+    // Prevent code generation as the function is for const evaluation only.
+    input.attrs.push(parse_quote!(
+        #[inline(always)]
+    ));
+
+    input.block.stmts.insert(
+        0,
+        parse_quote!(
+            ::kernel::const_eval::assert_in_const_eval();
+        ),
+    );
+
+    input.into_token_stream()
+}
diff --git a/rust/macros/lib.rs b/rust/macros/lib.rs
index f448e7f21c83..6550ffc5d0a9 100644
--- a/rust/macros/lib.rs
+++ b/rust/macros/lib.rs
@@ -10,6 +10,7 @@
 #![feature(extract_if)]
 
 mod concat_idents;
+mod const_eval;
 mod export;
 mod fmt;
 mod for_lt;
@@ -319,6 +320,28 @@ pub fn concat_idents(input: TokenStream) -> TokenStream {
     concat_idents::concat_idents(parse_macro_input!(input)).into()
 }
 
+/// Mark a function as usable from const evaluation only.
+///
+/// Build will fail if the function is used in runtime code.
+///
+/// # Examples
+///
+/// ```
+/// use kernel::const_eval::const_only;
+///
+/// #[const_only]
+/// const fn call_for_const_eval_only() {
+///     // This code will be executed only during const eval!
+/// }
+///
+/// const _: () = call_for_const_eval_only();
+/// ```
+#[proc_macro_attribute]
+pub fn const_only(attr: TokenStream, input: TokenStream) -> TokenStream {
+    parse_macro_input!(attr as syn::parse::Nothing);
+    const_eval::const_only(parse_macro_input!(input)).into()
+}
+
 /// Paste identifiers together.
 ///
 /// Within the `paste!` macro, identifiers inside `[<` and `>]` are concatenated together to form a

-- 
2.56.1

