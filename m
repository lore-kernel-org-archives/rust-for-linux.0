Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313486;
	b=aYMM0jhXcmG+J5clk6hfYjBVBtOMVeiP+bNVnOiuTuh0aG4sq7bV/ViOYQrFuEYx2iB7
	 CT0yOgLpEwJPPSkqpruBZzJfdZ9ZNpksymqnHLHPLqJLqBCW1wr75Ba9KxUUtggEvcYP3
	 nJHY3ucwvIL12w8iyAGspKpSb9eDpY+wDYlzJ6hk6rts9XmFYEUEMbU3aXE7Tw4zjDPmd
	 EvhFFlGpp0Mi5/5bMv4N1ql1JvhA15Hk7DVgUi4IrXa0kS73pE6E/UjHqOCSaahZTe6yv
	 M2aiJYqG2FjwRck2cSihWPLa5BYI5vF6D7lpkwzoooVWyNAAkiPBmjBaj/77/woPuwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313486;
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
	bh=Ac5XDybBXiyssycu98syRyvmUnI/1PKxL8CQyCnujLQ=;
	b=h+2JvFwJkOyJNsOrviNEfN4Yd9HKMxseq4j2oXVXQrld/Ozq32J1O4FPU02xNAMvlcy7
	 gcISAZ7SyflLZubPuxM7fagsw2wKWpzII4TNIqekvR+O+lk5jNA4YlYbBlWcdy9jFVfKY
	 FdHn0V6NO+Yz8KlX3pXyWWGGJkUnDbFmNwr1vwb/0heeLb5L/8qTkgbtKwx4OXRSBpAFu
	 6RUkEZswg2Mo+Mvyb61Scs2g6EkNHXBYHhoXmmNZxSZzbswkZPVK7Dche+C0nuuWxdPSP
	 dPtxJuKUjIOUqBn90tLiRf5jX5Z13fDaURpq2cS61tpQEvm/fY9hPAt2DtApqRTM/vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=y8GyUEOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.95.95
Received: from LO2P265CU024.outbound.protection.outlook.com (mail-uksouthazon11021095.outbound.protection.outlook.com [52.101.95.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC221606A69E;
	Thu,  3 Dec 2026 15:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC221606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=y8GyUEOz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BInag1a8wJzj5BGQUr27eK+Nl/71dXyN3frexNGIuwj18WdnmHq+alJ6+azWZjD5RQBCfqG4OEiTdFe2ASSg+cAxPKnoFnU6wE4f09vjbtkDT6EyE2dQhKtAeOoi9igTMZrbuNdbmHetJnFsNFRsd/diUOpeclj8eFZc8oGO+uJJh3Ec2/Jk57Ja0d/rJQWJ/PAt8iQHz5wOueZT4UM0yx1Xc2ABBnpKMsjq2hoM1zvyp9Lzk3NX3ZWvsaN7rV+yidYmr4EsWNqqiWXeggyGYUMCsOIv4ieK2Hkq1v955rY9zyruRwOsX4pXuip4pC/8+JbZiScXywChTYOsMjhWYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ac5XDybBXiyssycu98syRyvmUnI/1PKxL8CQyCnujLQ=;
 b=xIex0MHPgo0/Yb08OO1/dj333lcVq+3frteN6Q6G42VEdNQb9w3uzz+u1s0088skhKEuIc3HbPZBtnHKSKRg3+oONlITxkax+TFvCSxYNTygmFn+awpSNKxA9rVGR5ChhEsIHR81HDsZ+KCMVwBCsd7bbWPr5E4zCkDpeiFCE0ttS/sxFV7NotPwLe5FmOc8MnVM4fYdfQYZPcYFmtdeg1Cp9yscVJFDbWy0cqWOxkfYIXFUOE+ja8qI2OSjvy32B1nFdemWpyyAxyr1wh1gSBXhFMScixIfm90Q/ZeCPyhY/deiNpglxPyavna6GA8EBM8Q6cQs1TvXJPihznjZrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ac5XDybBXiyssycu98syRyvmUnI/1PKxL8CQyCnujLQ=;
 b=y8GyUEOze6S+xA/noRH0L9ElJWMgAn3Vq0WzfdowXOGxGbgQGPexZ1pJ696iHw4DA82Y6+vmTaOj3krKV3sz21K6deJYyKqU1wD0T04yCSvBBHgDgH3YzZk5e2N+plGye1I1sgELmuJRTpjblf9Lu5OwxWNO9V9gCU9XzOQyngs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO0P265MB7377.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:2d6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 15:57:58 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 15:57:58 +0000
From: Gary Guo <gary@garyguo.net>
Date: Thu, 03 Dec 2026 15:57:44 +0000
Subject: [PATCH v2 2/4] rust: build_assert: remove macros from crate root
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
 Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 driver-core@lists.linux.dev, Gary Guo <gary@garyguo.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796313475; l=7780;
 i=gary@garyguo.net; s=20221204; h=from:subject:message-id;
 bh=1KKt//Svpu7uKFiyFV3drdMBX2GURKhLG/SaGWVAdtk=;
 b=2cRTHLMfpWQKQRv8rGUft1UOrwlILgyiGSCTM1qS5KozmSHRLdmTEivF1cE891WoAOuPuoXhy
 923A3cKmfwSCw3K2+yEHZRoCDnRw5fqwBaZ6wTFzscWu2qb6KMcp0ZG
X-Developer-Key: i=gary@garyguo.net; a=ed25519;
 pk=vB3uIX95SM4eVrIqo1DWNWKDKD2xzB+yLLLr0yOPYMo=
X-ClientProxiedBy: LO4P265CA0136.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::12) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO0P265MB7377:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fc3b34a-bded-4990-31f1-08df515632a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|10070799003|5023799004|261009223027099003|10067099003|921020|22082099003|18002099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261102130727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	r4CPjkY/qc7KlFURcA18pPF4yZdHC+2xhZTDCjlIS06a3RTbJH60g6GJz/VlmzfpL3JZW/pwdb4tMQeuAzKZnjwbAm1ZrscmQKRny02o6vIKj9EHZLcXpQbRtDPG2wvnHLP9E5Bepkth+XxYekn4xuzqC5VABl48GrBz7cBCvoQTK6VWH6Q1MhY7GhG+i4UqTw6VH4Ruw4zTdS+F1I108ht20Aaw+DLLL+pTQVcK8vM9+Lv8BlHEaK1L0Mxf0wFBEXGf5zfyjCTK6ZyTM+8IOoVYPN4j/D9ivMrzij0UZg3N7dHHtLlC5mQ2t5B30lRZaWiijyDyOLRTsLFU0mFmGzZYNIE3SCS1FRcxLrxnSVoErhWpsH+1L3treEsyvPd0zRcRTa9rMQTzmaLbNTSJx51G0xq4OHbBVNqcoNetGUIwN78Arz4KgFL5RICjRjuSCXwX5oBstWhGF4h5nczo8hjTe5J5tRWNYbJ4FiJ9g6pWSZ/KsmN1ehTDp29mE1VgAKT5CIs/qoNefvpsjIMk6ZBdo2gXGWfrJ7R5V/vzDOca12Jk29drfRutT27CE6v6Q/ggi1ECMFKOCoH04fsWivXL/bv3Ru/j91kZnkGx0/bjRBQ9+qN7i9QxlCh9fQhjjdBgJWN62879GQ2Sr7b3z5tZVoxiiw8azQLnp0Pe2O+ZNCsTOeIDfyl4NA1psAw60weuM0elor24ROweCJaHmw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(10070799003)(5023799004)(261009223027099003)(10067099003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102130727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cm96cHRrODNyR00zUHVpUGhXb1kxRlFkOW1iczN1RXp3NlNEdU5oSXplQ3F2?=
 =?utf-8?B?eUpmeGx4WTBPbXh0ZXZyODhXQ3F1eFg5ckZISGRyTlZWdHdOdytodzREcDlX?=
 =?utf-8?B?dlpmNUQ1d0t0dTVWYzM4WDlmTUI0VEdiOUpzVzgvNTNtSk1hVUxWNGNvOWZY?=
 =?utf-8?B?Uk1RWnpyYXVEa01KT3h0b0pxbENQeUV1VWFId0lwVFNUWGh2YW9JUTRNVlJr?=
 =?utf-8?B?cmFNeldRWERsYm9oQ2dpN1hOV1JhbnFxZzhUVEY1TUk4b3FlcmttVVlFa0FY?=
 =?utf-8?B?STNXZktxS2kva0xTb3VRcE43dnJOTXBsNjk1aWk5YmpUTG93b0ttTzB4bTJ4?=
 =?utf-8?B?VnZQS0NvSGdrbCtqZkdBOEhKNlVvb1kzSGl3Nm1laml2TGVTTjVxMGNPd0dB?=
 =?utf-8?B?a2YvS2dTaGJETEFvMUlqZERPYk5xTndnUFdWLzNSM0FHd1NqZ3hjMUgySzN1?=
 =?utf-8?B?V3JIUzRxS3RWQXEwT1UrTjVGRXZaSXVKc21uNDkvVjQ2bnkvY3ZNaGNLS3RF?=
 =?utf-8?B?TnZaNWNBRFpEZ24yZVNVTU1wKzNUdFFYeGM0UEdHSDZORUx3TytBWWRFanBV?=
 =?utf-8?B?dm1BeGJiWVVVYU5acE1KdU9XaWNYTnNOdzdWYjhpRy9SL1pUQnJDK21ETkln?=
 =?utf-8?B?Q2I5RGNwN0JiQ1NsODYvb3dIeS9RTHEyRDBGTFoxb0piVG10d0QrQkpxRkJ3?=
 =?utf-8?B?MFllZUtXWkZpVzBLYloxaDRWL0dMZUJkeFFJU3VzUWpyUklvSlJEM1JWKzEv?=
 =?utf-8?B?VEtvS1JkNkVhUHBGeFV1eUVvcW9Bb0tOU3JQZ1lrTk8ra1RpTDFTSU5RVW0x?=
 =?utf-8?B?cjQxUU9abHN5dHNWSCsvTUE2TEx4V1hpQ3I5SENCUGFtMzB2enhOU29XWXAx?=
 =?utf-8?B?bnRpdG1wQlR5RU4yTkN5aHgzdzNOMHNMaVd1SHVYcFlldG5sVnpGQTdPTlBY?=
 =?utf-8?B?RXBaT1hBd2o1TlB4M1EzZ2xxMitkQW85Q1BQbEVmQzZqcjVDK2tPQmtRRkhx?=
 =?utf-8?B?dCtkOHBiOWVZUGRpNkJJMjc4OVBpR3pGY1JFZHQxSklxdTBtRXFaYnpGeFZ0?=
 =?utf-8?B?dTdkRWVvQVd3ekJoeGxHZTVCRVQrWmhWMC9oMWx4YmhLQkhVNjFtL0RRMWYy?=
 =?utf-8?B?VmFkd0ttZnFCVXJaL0pYd3NmV0lGUnlxNlNCQ1hqTFBlcVBvTUhrV2k3ZUsx?=
 =?utf-8?B?dmJiSUFRY2Nlam9nR3M1L0pWdEU5Tkw5ZVJqNVhkc3lvNFVLZFMzaUF2cHZo?=
 =?utf-8?B?bnROK2N6UlluZklMS3NpOVJ1VmtOREd3TnhzN0lxbkZqNXpoOWtpdjdydklW?=
 =?utf-8?B?ejFxcHFTZGx1R3Jyc0VmV3l2RUFTeTV5eHVSSEpFelNZdkhCQ0FRc2hRM3ky?=
 =?utf-8?B?Z0R0dWxyNENGNXVDYU1lNFpvRGdwNktLbS9QY3BPSzFNUVdPcllOcHJqRUVR?=
 =?utf-8?B?dHB5Z1Y4TUNCUWhPK3JzQVF3cm1TL0ZMRWNFMGVwcTgrY0o5QWFrMm4vQlJj?=
 =?utf-8?B?RHZGb0JyZSttdWQxaS9nRnJIM0w0clVYNkV5QURrRmt3VkFVMjdib1R1REZE?=
 =?utf-8?B?ak9RWmZtV1h0MjhSOS9uQUdydXQrOVNXdkp4S1h3S3B4MDVWSFUrNHF0RGdI?=
 =?utf-8?B?ek1lQkVlYnZjY1ljOTZiYmVXN0lETStBWWhBQXUyNHJDMUM1S3dIaTFwby9U?=
 =?utf-8?B?dzRFcDdGVGxoQjBER0s4b0MyYW1TZ3JqMVZHS250QTFZaURySC8yaFBHbG1W?=
 =?utf-8?B?ZGpqd09QUENNUFh6OUpXSWZLQzhtVkNDK0xvYU54UVhXVFJtL0puRzV5UUZt?=
 =?utf-8?B?ZXB6S3RTekpFNzMxSGFMVk1CWnlVSGd2QnBOTkdtbmFhajE3aC9iMVU3bS9u?=
 =?utf-8?B?QkZpVDBvQUt0UG50U09PL1A3M0hPdzE1eE9RL3R1a1diNitVRWZMNlkzdGJ6?=
 =?utf-8?B?SkwwZlhIMk91UFp6eWRHMTRhdWU1UkdQUHhhbDMwdjdVZndXVnpmRURnQ2xh?=
 =?utf-8?B?dkNaTWg4Mk9ZZjdycUkzdEdqYUlCOSt6SWxqTi8vWUNDYjdQWnNNZmlIc1RE?=
 =?utf-8?B?eDFRbDdyTFhHSHNkdXJwa3ZYWnJZUkNIUnNKK29GZGx6MmhUZVR3Z1NaaDUw?=
 =?utf-8?B?K0tyeHVrMjZ6NFJCZmFja0lERDEwL0pYWkFsQitmRHZrZ2dvZzdPZ3MxdlJh?=
 =?utf-8?B?SUF5WEVQQ202bVBZWkd3VlRYVXl6VngxWXB2V3hPcW1oaC9WQmtwVGVJVGc3?=
 =?utf-8?B?YXUySXVja1ZHTytENFV5VjFqb29aeUlmQ2YySFNQT0Y3eDZwY3VCWDNMcW9u?=
 =?utf-8?B?WHZZd3VKeG4wVXIrenl5VFUvNzJBYVAyQjZPZjJUeTh0L2N2RHh4Zz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fc3b34a-bded-4990-31f1-08df515632a3
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:57:57.0044
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yNvhaLj+5WoN2peuQ5sbC1aKGRM+IEYWVFvDvxXRuGI3KcMwPawh/nmmLQiN1iyfldvzZaO42wbLCGJsGkQmFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO0P265MB7377

Convert `build_assert` to use `#[macro_export_scoped]`. This removes the
macros from crate root of `kernel`. A few remaining mentions of the macros
from crate root are removed.

Acked-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/kernel/build_assert.rs | 24 +++++++-----------------
 rust/kernel/configfs.rs     |  4 ++--
 rust/kernel/firmware.rs     |  4 ++--
 rust/kernel/num/casts.rs    |  6 +++---
 rust/kernel/ptr.rs          |  8 ++------
 rust/kernel/sync/atomic.rs  |  2 +-
 rust/kernel/time.rs         |  4 +++-
 7 files changed, 20 insertions(+), 32 deletions(-)

diff --git a/rust/kernel/build_assert.rs b/rust/kernel/build_assert.rs
index c3acb9b68a65..484614738b1f 100644
--- a/rust/kernel/build_assert.rs
+++ b/rust/kernel/build_assert.rs
@@ -61,17 +61,11 @@
 //! undefined symbols and linker errors, it is not developer friendly to debug, so it is recommended
 //! to avoid it and prefer other two assertions where possible.
 
-#[doc(inline)]
-pub use crate::{
-    build_assert_macro as build_assert,
-    build_error,
-    const_assert,
-    static_assert, //
-};
-
 #[doc(hidden)]
 pub use build_error::build_error as build_error_fn;
 
+use macros::macro_export_scoped;
+
 /// Static assert (i.e. compile-time assert).
 ///
 /// Similar to C11 [`_Static_assert`] and C++11 [`static_assert`].
@@ -105,8 +99,7 @@
 /// static_assert!(f(40) == 42);
 /// static_assert!(f(40) == 42, "f(x) must add 2 to the given input.");
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! static_assert {
     ($condition:expr $(,$arg:literal)?) => {
         const _: () = ::core::assert!($condition $(,$arg)?);
@@ -134,8 +127,7 @@ macro_rules! static_assert {
 ///     const_assert!(size_of::<T>() > 0, "T cannot be ZST");
 /// }
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! const_assert {
     ($condition:expr $(,$arg:literal)?) => {
         const { ::core::assert!($condition $(,$arg)?) };
@@ -159,8 +151,7 @@ macro_rules! const_assert {
 /// assert_eq!(foo(usize::MAX - 1), usize::MAX); // OK.
 /// // foo(usize::MAX); // Fails to compile.
 /// ```
-#[macro_export]
-#[doc(hidden)]
+#[macro_export_scoped]
 macro_rules! build_error {
     () => {{
         $crate::build_assert::build_error_fn("")
@@ -203,9 +194,8 @@ macro_rules! build_error {
 ///
 /// const _: () = const_bar(2);
 /// ```
-#[macro_export]
-#[doc(hidden)]
-macro_rules! build_assert_macro {
+#[macro_export_scoped]
+macro_rules! build_assert {
     ($cond:expr $(,)?) => {{
         if !$cond {
             $crate::build_assert::build_error_fn(concat!("assertion failed: ", stringify!($cond)));
diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index dbed72844b31..4e5448858b5e 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -541,7 +541,7 @@ pub trait GroupOperations: Sync {
     /// NOTE: "drop" in the name of this function is not related to the Rust drop term. Rather, the
     /// name is inherited from the callback name in the underlying C code.
     fn drop_item(&self, _child: ArcBorrow<'_, Group<Self::Child>>) {
-        kernel::build_error!(kernel::error::VTABLE_DEFAULT_ERROR)
+        build_error!(kernel::error::VTABLE_DEFAULT_ERROR)
     }
 }
 
@@ -694,7 +694,7 @@ pub trait AttributeOperations<const ID: u64 = 0> {
     /// Implementations should parse the value from `page` and update internal
     /// state to reflect the parsed value.
     fn store(_data: &Self::Data, _page: &[u8]) -> Result {
-        kernel::build_error!(kernel::error::VTABLE_DEFAULT_ERROR)
+        build_error!(kernel::error::VTABLE_DEFAULT_ERROR)
     }
 }
 
diff --git a/rust/kernel/firmware.rs b/rust/kernel/firmware.rs
index a18f8b84f3e3..1abc66b84ef2 100644
--- a/rust/kernel/firmware.rs
+++ b/rust/kernel/firmware.rs
@@ -325,7 +325,7 @@ const fn push_internal(mut self, bytes: &[u8]) -> Self {
     pub const fn push(self, s: &str) -> Self {
         // Check whether there has been an initial call to `next_entry()`.
         if N != 0 && self.n == 0 {
-            crate::build_error!("Must call next_entry() before push().");
+            build_error!("Must call next_entry() before push().");
         }
 
         self.push_internal(s.as_bytes())
@@ -369,7 +369,7 @@ pub const fn new_entry(self) -> Self {
         if this.n == N {
             this.buf
         } else {
-            crate::build_error!("Length mismatch.");
+            build_error!("Length mismatch.");
         }
     }
 }
diff --git a/rust/kernel/num/casts.rs b/rust/kernel/num/casts.rs
index 7e6c7dec747d..ec6f85ed52c3 100644
--- a/rust/kernel/num/casts.rs
+++ b/rust/kernel/num/casts.rs
@@ -81,7 +81,7 @@ macro_rules! impl_safe_as {
             /// ```
             #[inline]
             pub const fn [<$from _as_ $into>](value: $from) -> $into {
-                $crate::static_assert!(size_of::<$into>() >= size_of::<$from>());
+                static_assert!(size_of::<$into>() >= size_of::<$from>());
 
                 value as $into
             }
@@ -217,10 +217,10 @@ macro_rules! impl_const_into {
             #[inline]
             pub const fn [<$from _into_ $into>]<const N: $from>() -> $into {
                 // Make sure that the target type is smaller than the source one.
-                $crate::static_assert!($from::BITS >= $into::BITS);
+                static_assert!($from::BITS >= $into::BITS);
                 // CAST: we statically enforced above that `$from` is larger than `$into`, so the
                 // `as` conversion will be lossless.
-                $crate::const_assert!(N >= $into::MIN as $from && N <= $into::MAX as $from);
+                const_assert!(N >= $into::MIN as $from && N <= $into::MAX as $from);
 
                 N as $into
             }
diff --git a/rust/kernel/ptr.rs b/rust/kernel/ptr.rs
index 2c12e4fd4572..ea12bc7f4f10 100644
--- a/rust/kernel/ptr.rs
+++ b/rust/kernel/ptr.rs
@@ -5,15 +5,11 @@
 pub mod projection;
 pub use crate::project_pointer as project;
 
-use core::mem::{
-    align_of,
-    size_of, //
-};
 use core::num::NonZero;
 
 use crate::{
-    const_assert,
-    num::FromConst, //
+    num::FromConst,
+    prelude::*, //
 };
 
 /// Type representing an alignment, which is always a power of two.
diff --git a/rust/kernel/sync/atomic.rs b/rust/kernel/sync/atomic.rs
index 6d27898add42..17e60e1710c8 100644
--- a/rust/kernel/sync/atomic.rs
+++ b/rust/kernel/sync/atomic.rs
@@ -25,7 +25,7 @@
 
 pub(crate) use internal::{AtomicArithmeticOps, AtomicBasicOps, AtomicExchangeOps};
 
-use crate::build_error;
+use crate::build_assert::build_error;
 use internal::AtomicRepr;
 use ordering::OrderingType;
 
diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index b6a2aab12a50..e8c342ec5c61 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -27,6 +27,8 @@
 use core::marker::PhantomData;
 use core::ops;
 
+use crate::prelude::*;
+
 pub mod delay;
 pub mod hrtimer;
 
@@ -619,7 +621,7 @@ pub fn to_jiffies_timeout(self) -> Delta<Jiffy> {
         // The quotient `(nsecs * HZ + NSEC_PER_SEC - 1) / NSEC_PER_SEC` has to fit in
         // `u64`; `nsecs * HZ` does not. With `HZ <= NSEC_PER_SEC` the numerator is at
         // most `(nsecs + 1) * NSEC_PER_SEC - 1`, so the quotient is at most `nsecs`.
-        crate::static_assert!(HZ <= NSEC_PER_SEC as u64);
+        static_assert!(HZ <= NSEC_PER_SEC as u64);
 
         // CAST: `i64::max()` makes the value non-negative, so the cast keeps it.
         let nsecs = i64::max(self.as_nanos(), 0) as u64;

-- 
2.56.1

