Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.91
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928405;
	b=CVmYIq4HMyTulht7tCWMNUyj82J1n2sgmqjwch7uUv1duzg9QLrIa9jdTpE0I9N3StWI
	 6XwIXSLrpNTinI/jzgkGPwiZjO4UlPkXNcnW3qscqtZ+mleHIyvYka7RT06T+FBuCUBLT
	 7zp1Qay2FmxLXNg/yO/UIvEyAKulFeQdy3ifkmgY/8rclIqa8xniIyfePDQ8GWdYUD4uB
	 vJ8iVX5xMhbE4/IgY1ECBL+1bJRIhRvMNmGc/Gwo76w2HFTe7JxnwewFcDFC+jH4c7DFw
	 Y8FekqdEmd/+rb4VjokXSKx14b+GCgTeS8n1PREK1fYbwMxm03pw/cvN/UcGWSDe6xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928405;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=kej5Q66JJ8e1jzxYZB15isf7iO4t6mu/BhQG7t0wSDk=;
	b=pWDt8lYvSUcRk8/oc42jYwHt44HITRzzdu0+FSNjKSVDXs3lD2NBRdMxCkzXhGDL4/76
	 KK9BgY4Blp7OVnNNFJAyRsNYJ7xZmOo6P/EBNgA5n1+/34jlCi+5GJYqdrFmF6h/AW39n
	 UDu/2idqkUDTyDzKb4bdpRJDnTsHk9Zvi+IDCsU3qAw9A9pqeZSp8/b+GFJdtHJNOCfr0
	 dSmg1t25weQC5dZhdKlPtZ5GIh+XTtroZHxUCssX5n/H54TTbTWjvxdguUFyuRgBuQJT5
	 6MWHfh45sFyZqSaxleVI3Si8Kxs/v/1++r7ZiqdAnCLMnM3Bi22vLzQJeNx8s/Pq5KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=lrHt2owi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.91
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022091.outbound.protection.outlook.com [52.101.101.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83905606A339
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 18:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83905606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=lrHt2owi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tZ04QbXlze2chMDpKs65NdZwZtu9nyqII9zCyjNx1CtGTLaDrpl5ASJA0vj+Btygbbmmm8TX0Ia+YzykP7HzO6n0276JxYtGfAtj6nSiHjJOBNUQqZYVI5ZnDeasSUMQiQe/M+AwHhoIFOPOpNwp1281BQaauiA9zcgrOcsVaw1LPO1dyks+6M+tEZK16/wgLjwZBJx12hxjysP4zDLQKeesJ/rd0cp3g6vpCwEkfP5JI37F8BX+ol3roPf8lup6l1Lqv9HcFvNXOo0m2cQAWxx+HCgfNUu3s5UxzsuxRtKU3kcZsaMTWDxBvxhSScQ6mUvHXboOg23ld3BAUASwvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kej5Q66JJ8e1jzxYZB15isf7iO4t6mu/BhQG7t0wSDk=;
 b=K0Q17gxhcVpYnGZzDofNQVZkT7uuxJM3lfw+/JfUqPIMcvb2Lj54IwEf7Sk8Hvp/u8fZSYl1B9sz3bYKwORWQ7Fl6dXkPt4BulMmd6lDRuE57q8ZCSRUjo04ELksSY6LAT7HpGdDOxAsRN1WEB8tqF7nf3DOyLuWnEK8n5jh9YQBgZptoMpOIFQAWsWcf4OwNQ+f4EyxRlRQJFj1KYQY15RSsVsRwoQow6HKkC/3runojePREsIbtfbZhV8SJfxUJ02IBvYD1++C/AIBVs71z199ZC8meaKZRAe1P1tUYkuZLoptbZchoRntuud13LY01YOoGXyhhLLoQDnk/ePsxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kej5Q66JJ8e1jzxYZB15isf7iO4t6mu/BhQG7t0wSDk=;
 b=lrHt2owi3fw59Anq5WJCTLPz7N6tmWihu/8RdvfoMtGL5x6d52qQJ1qpzHT8HhNRHPO+ThXlEpN412/cqqsgM5tO+WXvqqr7w5fibdgdr+sYewxEPD48NYa149Pn7cx44TzfGJRa0uJ0ByvT/PQmO71CrL9GqHSX4N48re/h8OQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO4P265MB3536.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:1ac::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 18:46:40 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 18:46:40 +0000
From: Gary Guo <gary@garyguo.net>
To: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org
Subject: [GIT PULL] pin-init changes for v7.5-rc1
Date: Thu, 10 Dec 2026 18:46:15 +0000
Message-ID: <20261210184615.3706992-1-gary@garyguo.net>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0115.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::19) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO4P265MB3536:EE_
X-MS-Office365-Filtering-Correlation-Id: 19219625-cafd-4fd3-3a3d-08df56eded84
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|376014|7416014|921020|18002099003|10067099003|261026140227099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261021135927099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|5023799004;
X-Microsoft-Antispam-Message-Info:
	/d6tq8/SyzEzEAaos8/R6/YppP8YZocuSmFyabqns3BIf9jv7OD9nvdR2bVzQoRD9/e0d8K+nBNOw4yC35B1JNLnpDSQtMRP6hS9aebTiJE9rfQFDW6LYn1ySj0Okvy+URa9vWdSjDBiqTN73uNI1UCZDYsjlGj/LZuadPI/+HREOBQHRAFeD+7IkhJhNhI7KbpnirOMiDxoZH1cnSPNHemS42/R/RSelzRE9eABmkmrEL9cLEHTgxzxsg5/GqdiG+BwfdTR/Mj2kgIwmutHxQY1lfaGK/v+3bog3QyddHoqslcfav+wJbb8hdFdPzs34jRDcBbn7UkVwRe0CNcItxLFXoq5SpLN+rCpsobAFcv300h0kylAOdfuHl7KihBIOpX5BnEWPQDj4CHmSN1DmUwmEEZsLSBttsVCrDQIx7whI9KKzj9EbFKdeNLLYo6NQvPDnxkLA/BdyzLC12oCm5BTrodvj2GelYMa5z5qT/piPhSytbZTh4cMA85qx/lapynUNPpHP74UCTGUkvVAbg5CFe3fdDm/5zKmvPAYtDZWfS3yvCfP8JaURmWXmK+ZbGtalbSjpenSbjB0qlJxW2TOF1+3rpu3D1jSzfWJdeD00AoMXMlF1fUqvWZXUWufNuptRS+zjWlGYjkjHQTc9rNs2Yyn5xbMQe9/lry72xD/gR9rtaldfYyDrzTqraMpTnrTPJ+5PQBHAomIA3EoNQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(376014)(7416014)(921020)(18002099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jT94cC65sSxHkJRIpjSiysxU/qib72DF/PX7w3R7kIq4Z5O6mJfgWYgyeKaH?=
 =?us-ascii?Q?AQ3lYoxxSx2Ooq36EjAvfDPc9abDwtiktS6xxeiR6b90UZlyS0e5n7T7gEVb?=
 =?us-ascii?Q?NZYu97P9leHGd/oHtJnpucCTdgLNcXNImpVFKt1RJqcE5D5rWHQ93OIAvBMj?=
 =?us-ascii?Q?VtTuen2nibB+IXpOp9YCYM7phfBTHGSL3mjQ4Q4Pv2wLO5qHrzIj+OrogLsL?=
 =?us-ascii?Q?nAqjg1UeDSkHsF66d6ONdC1KJnEVAIoJESAXvluS9P+GvR7ap0ebEaqI/1yN?=
 =?us-ascii?Q?gAElxm4nSyRVWQxLw/M+iYE0cOcVvK/m+98xxJ9EefL5bA/1Q/VjB7tdymDC?=
 =?us-ascii?Q?Xe9087BeYn7O7Zz5sXS8xsuMjHc/WwXxVS/4JCM9E5i1Xlaxs/wdIa5RRxO+?=
 =?us-ascii?Q?S0vRY/MY2BtjuDjIzrGpw0cT6M5lmjxzItEd3KDOiAU50qSkoZC2ELlOzrNv?=
 =?us-ascii?Q?oK0+KyQH/KbjAoClGrnDcyfpdpVmN+j3vKv7VQD3eUKA5MzurPQwaL4bNmk8?=
 =?us-ascii?Q?UjVV/mByxIo1X6wtfpnaEJUNaOlZUyVBnIx6jpQJivbXg/OU1kT6T4Jpd1eX?=
 =?us-ascii?Q?wEpwo/Wcv3Hoy7XWbsr0fy/Lakfzg1t6+xrHG5NPDlkgFtKlTUH9ybrZBSRF?=
 =?us-ascii?Q?M9rPteDlqcSKepTw9CkgviS0RbqT+VNvplrU00qSxOVLfieRMRTjGRm/S41o?=
 =?us-ascii?Q?omO3ZVW387JCIv8r+iGMtaLlc8Afo/F++4xtE7V69LlA76KZKT0p3/9iUuYx?=
 =?us-ascii?Q?7erc6+/DK1atAeTNKYyTqtGk0FdABi+PR0ONzK6j+YLYEiAIRViZ/1SY5/7c?=
 =?us-ascii?Q?/kDw7RdHUk9DAPQmgrsUtm/vyOZ7FqdOIKPRtfR8l92DPB3SKA8iXFOnKzcy?=
 =?us-ascii?Q?lP1sHIl5d4DpKYGbfkNL2RgTowAZ5pgO3GlEGW9euLZEqsvT5XnprI78T4H7?=
 =?us-ascii?Q?mElLMYUJzjE8aCLAbssIe9sDfugHvKqwlEVJ9ZZvZDqSIQ/CoNHeNL2YKYCW?=
 =?us-ascii?Q?pnFJmRwCBc+CIj3nrOr8eGkmXN3bp5DXGgR6eAfanvuwJb72Y+2gqRoygjAB?=
 =?us-ascii?Q?BsLBwbEddhS//d4PNK5u4PSCGahJCABdPgbDlu31L9nu08yz89W11wL3XYc+?=
 =?us-ascii?Q?YI1OM+bhzsxdE+fS7oRVnv5JUqsQGLU0k9kEmiBC4uW2qPhZhL1KzAwf8Ako?=
 =?us-ascii?Q?aGmt0hrSNw7DXKScc7MHtj11WO3fFP+4tTcCCjTPAtN2Y1sNQTuoO3Og3f0j?=
 =?us-ascii?Q?eZsghtGULZx1KoeLoK6SYc9kbQDlKyOVCUD39u6SrTlHhARQ//7xcrqy4gDP?=
 =?us-ascii?Q?R5GffWeW1Qf+Frp2fc6fjCPbRoGY7mZDHJ7vb2XL59zrUk+qncgcTwzvdknF?=
 =?us-ascii?Q?2EnO/1SbZm5j27gUGuIgGZbZrt6P99sor9ImJogam10K0z1DHIH2z1knywiB?=
 =?us-ascii?Q?TelH3YYBNSwAKR7B9DCWz6pJyVtGSfz01qS3O4WKJXqohK44mkQkXYxH+vxC?=
 =?us-ascii?Q?gjSiuthrivSqu26RC5z6rA+jOURfZGfdqYV+pEBcgQCGdey4jGlGKLZv9Ls0?=
 =?us-ascii?Q?f+uPqR0c9Xn3zxkaOt23RnFSIXDnnvi7duXxrKnAMVV1AwkVtBUsIHmIGtZg?=
 =?us-ascii?Q?YFo5L5uNEyJSIyHpzku0H2FUv6iMKK21YhkIKA5mQdz6yQDe/fyXy6GtXPZ4?=
 =?us-ascii?Q?88ccdenYedjvCUP8E6LFz0j2OFSTvwA0S/Hs2ce6oNdMOLvs66uX8TPLK4vA?=
 =?us-ascii?Q?Rede/ADuCQ=3D=3D?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 19219625-cafd-4fd3-3a3d-08df56eded84
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:46:40.3152
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 37XysWkF70IGwrV8YMReByP1o0NAoKrSbajjF+bV0YfBow4LRjFpCvLFeIECILK+urK1xSCER33UsKRR8m6cMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO4P265MB3536

Hi Miguel,

Please pull these pin-init changes.

This round is mostly cleaning ups: a notable thing is rustdoc rendering no
longer place `project()` everywhere on public structs even if all fields are
private.

Self-reference feature is introduced in last cycle. It is already heavily used
in the DRM Rust tree; and it seems that it works well. A small issue is spotted
about Clippy giving a `multiple_bound_locations` warning, which I personally
classify as a false positive because it fails to recognize that these bounds
come from different places (some from user and some from the macro); this is
fixed by normalizing bounds to where clauses which I think actually is cleaner
anyway. The self-ref feature is also now properly documented.

Best,
Gary

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://github.com/Rust-for-linux/linux.git tags/pin-init-v7.5

for you to fetch changes up to 98b967db628db1ecb25441201c47a8af608663d5:

  rust: pin-init: internal: normalize bounds in generics (2026-12-09 14:58:15 +0000)

----------------------------------------------------------------
Documentation:

- Document safe self-referential struct creation in `#[pin_data]`.

Cleanups:

- Use the visibility of the most visible field for projection methods
  instead of the struct's visibility. This hides the unusable `project()`
  method from public structs when all fields are private.

- Hide `HasPinData` implementations from rustdoc (the trait is pin-init
  implementation detail and is already hidden).

- Handle Rust 1.102's `clippy::large_unopt_stack_frames` lint.

- Normalize generic bounds into `where` clauses in generated code to avoid
  `clippy::multiple_bound_locations` warnings.

----------------------------------------------------------------
Gary Guo (6):
      rust: pin-init: internal: allow `clippy::large_unopt_stack_frames`
      rust: pin-init: internal: use visibility of the most visible field for projection
      rust: pin-init: internal: hide `HasPinData` impl
      rust: pin-init: document self-referential feature
      rust: pin-init: internal: add `new_bound` helper
      rust: pin-init: internal: normalize bounds in generics

Miguel Ojeda (1):
      rust: init: clean Rust 1.102.0's `clippy::large_unopt_stack_frames` lint

 rust/kernel/init.rs                    |   8 +-
 rust/pin-init/internal/src/init.rs     |   2 +-
 rust/pin-init/internal/src/pin_data.rs | 201 +++++++++++++++++----------------
 rust/pin-init/internal/src/util.rs     | 120 +++++++++++++++++++-
 rust/pin-init/src/lib.rs               | 189 ++++++++++++++++++++++++++++++-
 5 files changed, 410 insertions(+), 110 deletions(-)
