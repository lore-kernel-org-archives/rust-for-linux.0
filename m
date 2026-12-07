Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667448;
	b=44MLsTqXRvFVpM53SODXtMNcHtmGC78izlyL4pkZaZaKqCuxHT0Ajv5sGIc5ZaGoQd9N
	 8j24zeAyKH9/04SXr1KtfMTs4g+H0zzJPmRteoUehyTvGJnzxZZsu9vLUErKeauYy2jsw
	 ufn0FkTYD5+L4CZegE6IPDrdJJckCttBSR7L+R+mxvlOFPqfwyNliXh+BCSgfSxkFaaWX
	 9l0FXSudCAdeFp34IPG3uSJc1Oy+YUm21eFdy4BEHkgG85zvOf3m8LZ4QkI18cKilRM6S
	 s2H5smTmhqDKkQV7OUXsf2kXJ5at7tmk91acPiHzKdIxdFzVBMRvWL1UgL2+/5/CGWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667448;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=T9nUzvWJu9+cyH1rgJx2GiZMF7Zlnqbl94uJvRe4EVw=;
	b=5ZleQU3p8YpXfOsV3y61JkulNZu5szuBnDhaHZ1H9SbDUpEM2dfevxmD6NYjOr3b5H19
	 R45zMTxSKduiPV1z8znGSAtbhH8WvzOPoHXZF6uB0ZadHW9nCp41RaoSjQteRFZx3EtrV
	 SKokAFKW+PQ21rs8+xhCv0JjZhu9vs8l662nh5kaHyTfjUxJWXOxldis2luORsyjqJwwv
	 3vbz0W7yPw7XEXLHClZcyrbr3S2gu4jYLn8MWr/6NnsT9dN4WhBOeEtAKBQJzBWuLdFAx
	 HOg+mnTIR5of6+mAGIc23WJaRGO9N8XL/jNV/vkNmSTMTyWMAMLne4TDd9yvmEe+oFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=FfYwPgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.100.73
Received: from CWXP265CU009.outbound.protection.outlook.com (mail-ukwestazon11021073.outbound.protection.outlook.com [52.101.100.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE69F606A31D;
	Mon,  7 Dec 2026 18:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE69F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=FfYwPgW+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FT06t2rFN6WkI/aRrsPOt1Ofco6UbpDGG5ACVqiSJEGwhED7OGIwPvFAsPIZW9VOYjiEHHtvVHke9qa7TNrSirSWf/7peqPu2UQeFz3eyhAgA7BGXfpIdpSf1Mkr8J+emGLE1FWzXVCWuaphMDDNNVP75cSnj1Wdh1NHwxGXQrnJUHfGDkcgUODBUYxhy5yCspkyjSHV8cdvtc0oIz8JOp3axKS2oP0+EUSQY2Wmi4V3/lKGBB3qLKbzY09gERPm+CslPlxa9aVJFJJ6d235O/8g9wqC9XmTjz7nheHFrQ1QMCXWgJs7tOAEnbBrgS1QLFcT5m0RnUOAcTWGLX+77g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T9nUzvWJu9+cyH1rgJx2GiZMF7Zlnqbl94uJvRe4EVw=;
 b=BZmZNItdXbZA+8mcbm4QMCHDr4Pb1zLVEhnp5sKDmsG8bOXjl9zb2QNlfC1mRhvO9C8UKHAt+NIiJCNjy8TLlnOkubN/IBuyDbVCvgvhaQAZUQG20elaOQWExlI9o7zWvdOb+VjKGxMwGQlmuHj3XK5a0JmYeEa2zJ1F2XasnYvbjsEhmRg9qDx01/DKkGWbykOx5FjGESZZTlWqEgvr/6KroIyVRjQEo3fJNbVgh2FmVnKUckKxxd9C6okyOu3K1kteFf7qNn7fEzMW7bfy2L74uGIIJYeh73MaTXdNVl93igNxx8qTOAtMQ2L4Pvx2elQa3dR500LIq6oOofEOEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T9nUzvWJu9+cyH1rgJx2GiZMF7Zlnqbl94uJvRe4EVw=;
 b=FfYwPgW+Bj5YR4qHlFRvo5qbMGAOhFu0fdtJqFVoonHTAf5LXDKlaU3OJVEDYBgxadDEzgVHGww12lcrMTiUkOvfbENE0RKR1qoigsiLYRv/SWhnpYlpxwr/2D86Wh9bg/hM5F30q6yggiEejRAeYgep03B+3Qma3oiyD+MQN4U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB7831.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3b3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:17:25 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:17:25 +0000
From: Gary Guo <gary@garyguo.net>
To: Benno Lossin <lossin@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] rust: pin-init: internal: normalize bounds in generics
Date: Mon,  7 Dec 2026 18:16:51 +0000
Message-ID: <20261207181653.1574957-2-gary@garyguo.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207181653.1574957-1-gary@garyguo.net>
References: <20261207181653.1574957-1-gary@garyguo.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0490.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::9) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|LO8P265MB7831:EE_
X-MS-Office365-Filtering-Correlation-Id: ee7647e5-74ac-44aa-4b65-08df548e5855
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|10070799003|6133799003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|3023799007|921020|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261022113327099003|261022115727099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	JPHVdAkB04hzWnbXmHQrCelUqC9Yf4YwsMN/zmso0kh5u0IBmNTKGo1dOh74ft5EOdQsSz7bNhbKTLApdO33cclyE1y/67fs+YRDTO3Uw4XDvF1CUy8mv+85e6TBhJGDWLFL2q4u8LIKL53p/hmFxv90qgD/2ViaY04+HuFONsezkzR3LAFNNooV8jO4H8l+SkOmwGqacQfKN823xx5Rd4NSxVaVw2QxK5DnjexJ6Z6Gx6bT+d8noKua5stv50cmNELGANlcNAASy+iSSuOLxU7st+IYKNrnQBu4OGUJZ1ur0OnsZ4zSwW+6KVq1Wc6sQQbndzLcLquFsegqV5xc/pXMN7CibfQhhbiFxvBCuJS5F8pHcquyUuuvIZqKiczxWRd1HFe9hqMu81BJR0YHaelyTYL6iirFZ+nZyaB/5vPL1P0aZvVbZ/be9lTeiqUc1y65+5SjGNCBq0Mtac1eDoQ40cNlzci4MUzxsbX7QBtFdK51vkhw86umpPpfq/EG2cTyPSi0XWd01aWIJf9iGD9UVeAdQNnduDPpULWedarJcGyajAsolNHMMs7tb4iJHi/JxbNxz/GxnfCtbZjsQEWwuBgsFFvidkLkZLJP/jMzCUJyDMphGWwkym/263/WpqY5nV1nVomfdacbzorHHFTB/efyoP0gS/b1jQ7lopwKJOopWTT+fxmo/Wld79NRHUUaMGYF5EOJz0Vw22z0hw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(10070799003)(6133799003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(3023799007)(921020)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022113327099003)(261022115727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1KLDOsyXQjsky/ML4NuXEaML7R6rsPq1hMS2qIipRd40J3nEt5UYdBYmleR3?=
 =?us-ascii?Q?OQMkKopxfeIHlb6YAZzWAWaTao+h+Qo/NEZzvvW8b89RljnM/z1UDtg5e5BJ?=
 =?us-ascii?Q?Q6xssVR3n5LCUMUQvbzwY5A0Y4wbTR9OxECkoXeMyetZCuDfYhCAiY0/7hCu?=
 =?us-ascii?Q?faQQigVZrQO4BVMFsbcmQutSb4wlm9K7ycz0TwHCLT5CiWm0qtiqcP8PcVLr?=
 =?us-ascii?Q?j97DHbnVlLU5ZdcYUxPH2L6sr0zHh059GEZeQQYNEumXFlbRDMtEwyZgn7k5?=
 =?us-ascii?Q?PPCvKJaj5n8zO01tNCqIYJwC1qvDCicuZGkLYpl8UXq14rBJN4kc8TxipMMh?=
 =?us-ascii?Q?qIwETfnIlaR0V26EehbgJGYjubZaeMaC05LE+nIOt4RHTzKzlXxq5xUbcS17?=
 =?us-ascii?Q?QKMk9/QFJcRWtigfzstUcx305IiTbiU5vk0l6AHG5z75yHR87R6FaWrMOHI+?=
 =?us-ascii?Q?XvCBWfIHfhjol/RB9cGUXuT1KJmu4ekdEebs7v9O+zwwzTIypqYDAGy4cySX?=
 =?us-ascii?Q?mPSf9XBspfGpeHVmauDy9QPEB9RvjO+jRQN94vl1INZZZUYqOT5MelQWoZBE?=
 =?us-ascii?Q?UJ7i9qz8gR/MZaHBTRyQJCi2Trc0g1Hea55GlqvU+3eqF7YCcyfP7OIo+FJJ?=
 =?us-ascii?Q?xTFkx9JAn1zn/pYirI/ePX7JVjwAM4yNTTdEYYCpo98vPPI0eubNHrLNNpin?=
 =?us-ascii?Q?kb3SPj7jYJGJOPLLAR3j7h9rUD7oOJjH25URqHA/PpwCJGptrHQhW20Bx0MH?=
 =?us-ascii?Q?ZJmyxoK2zkA4BGWC7ypBGin4PJSsOmTmGuleX9AAd9a2HVHV6yKu8W6A9aPS?=
 =?us-ascii?Q?5aEgX9tM6HQ49eKFcKp6GSTp9nNZhADmMr++BfnTK8LqlxZCrmuhaXeiVCWx?=
 =?us-ascii?Q?GjpeyzX8x0ORjaRRyzFTtnzfca7i9941qQGhZt9ogf27kiuM9gYDT4C5KudU?=
 =?us-ascii?Q?WpPd0P1yyX/hlZI/ctk8dYNjEXszu4jxXtVTJK6Qy+T4p7J43wa+nbpnHvYF?=
 =?us-ascii?Q?t2raw3I+J502RleQxdDQPCPhE4gbsA0kx8N6EL75mp71WmgCmRa2SX1va0Y2?=
 =?us-ascii?Q?0w3jOPR6mqlnvoNY1ITUMR0LUL7LFJVLZaVMs/HfTWkZeRnsWSlr4TVM8KF2?=
 =?us-ascii?Q?XGM+2F7D9imdoEZt56+OTEhfYvHfBj+1Bjkc9fO/8lUh+aZ77e5bFZGdZ9ti?=
 =?us-ascii?Q?RJgU/jFGQhLmiOHM9JPzy3knJwsK47O1rPOv5NyaRGfyRG5zQlZoNPt43QUY?=
 =?us-ascii?Q?Fx35PZ+5GTswV+WtX2nerybHmm6kCz/XPRDCFrpjKB9sUgmoDcPY5wtk4ysW?=
 =?us-ascii?Q?i3ifKfGC8EU+UD+r2NhzKIuus8YyFV7wBLd74W8av/8p+qZmqPE7qysoU22s?=
 =?us-ascii?Q?YRcKOH2ypoCEOlrNlRJ4SlWohv3OlAm4TzmjstByfU/sxLcFCVQDh6q2vYws?=
 =?us-ascii?Q?EOZmZ8ABfP4UirtweduUt2jFu2KPQZSZFvYoBYxa+OLuaFbIUFZYNg24SiOd?=
 =?us-ascii?Q?QlWP+9GkBzdCmF94qd6v+PSZDRncEJzLzhZde8qN1jkv5o8cUVfbtPOx6Bbt?=
 =?us-ascii?Q?WxcQpxH4MeD0Py2z2DEcWj0iDXAxM+5/GvCBTApOcoHytHlEKqH/71Yb6ABd?=
 =?us-ascii?Q?1kkJ1Y32VEv+3Hgar5MejTPtHY573oa98/qeOR3z3EB8+65UNDCWijrXlaI4?=
 =?us-ascii?Q?kehByPWMkCC7MSF+9eEPeeYJJT4RshgtfLvkgQRzMzPB2eJYYbVzx9RglJnz?=
 =?us-ascii?Q?CthuWn1RGA=3D=3D?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: ee7647e5-74ac-44aa-4b65-08df548e5855
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:17:25.5052
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7R3BAs19kDX9GUZ2bgZqbVrRoLCdFD4H3ZGmotPApygwG1W8zPAMXSjZtEKikdTEF8WGanSH6aY2HsYG8mu0EQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB7831

pin-init self referential feature needs to inject where bounds so Rust can
rely on lifetime relations to prove wellformedness. This however can cause
`clippy::multiple_bound_locations` warning when injected bounds appear as a
where clause where user defines bounds inline in generics.

Normalize bounds in generics so everything is consistently represented via
where clause. For struct definitions and places where we do not need to
inject additional bound, still use the original definition from the struct
so rustdoc rendering is consistent with the source code.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/pin-init/internal/src/pin_data.rs | 158 ++++++++++++-------------
 rust/pin-init/internal/src/util.rs     |  65 +++++++++-
 2 files changed, 141 insertions(+), 82 deletions(-)

diff --git a/rust/pin-init/internal/src/pin_data.rs b/rust/pin-init/internal/src/pin_data.rs
index 8fdb02ba0f3a..95737037a0bf 100644
--- a/rust/pin-init/internal/src/pin_data.rs
+++ b/rust/pin-init/internal/src/pin_data.rs
@@ -247,6 +247,8 @@ struct StructInfo {
     self_referential: bool,
     /// Existential lifetimes defined.
     exist_lts: BTreeSet<ExistLt>,
+    /// Same as `struct_.generics`, but normalized.
+    generics: Generics,
     /// Field lifetime genercis with outlive chain.
     field_lts_outlive_chain: Generics,
     /// Field lifetime genercis with outlive chain, with one chain for covariant fields and one
@@ -349,11 +351,12 @@ fn expand(
         BTreeSet::new()
     };
 
+    let generics = struct_.generics.normalize_bounds();
+
     // Collect all bound lifetimes from generics.
-    let bound_lifetimes: BTreeSet<&Lifetime> =
-        struct_.generics.lifetimes().map(|x| &x.lifetime).collect();
+    let bound_lifetimes: BTreeSet<&Lifetime> = generics.lifetimes().map(|x| &x.lifetime).collect();
     // Collect all type parameters from generics.
-    let type_params: BTreeSet<&Ident> = struct_.generics.type_params().map(|x| &x.ident).collect();
+    let type_params: BTreeSet<&Ident> = generics.type_params().map(|x| &x.ident).collect();
     // Collect all fields.
     let field_idx_map: BTreeMap<Ident, usize> = struct_
         .fields
@@ -510,7 +513,7 @@ fn expand(
 
         // Otherwise this is completely unbound. Let Rust compiler produce that error instead.
     })
-    .visit_generics(&struct_.generics);
+    .visit_generics(&generics);
 
     // Obtain an closure of invariant fields.
     //
@@ -579,26 +582,25 @@ fn expand(
         lt_token: None,
         params: borrowed_fields
             .iter()
-            .zip(std::iter::once(None).chain(borrowed_fields.iter().map(Some)))
-            .map(|(borrowed, prev)| {
-                GenericParam::Lifetime(LifetimeParam {
-                    attrs: Vec::new(),
-                    lifetime: borrowed.lifetime.clone(),
-                    colon_token: None,
-                    bounds: prev
-                        .iter()
-                        .map(|borrowed| borrowed.lifetime.clone())
-                        .collect(),
-                })
-            })
+            .map(|borrowed| GenericParam::Lifetime(LifetimeParam::new(borrowed.lifetime.clone())))
             .collect(),
         gt_token: None,
-        where_clause: None,
+        where_clause: Some(WhereClause {
+            where_token: Default::default(),
+            predicates: borrowed_fields
+                .iter()
+                .skip(1)
+                .zip(borrowed_fields.iter())
+                .map(|(borrowed, prev)| -> WherePredicate {
+                    borrowed.lifetime.new_bound([&prev.lifetime]).into()
+                })
+                .collect(),
+        }),
     };
 
     if let Some(last_borrowed_field) = borrowed_fields.last() {
         let field_lt = &last_borrowed_field.lifetime;
-        for param in struct_.generics.params.iter() {
+        for param in generics.params.iter() {
             match param {
                 GenericParam::Lifetime(param) => {
                     field_lts_outlive_chain
@@ -622,54 +624,43 @@ fn expand(
         lt_token: Some(Default::default()),
         params: exist_lts
             .iter()
-            .map(|l| {
-                GenericParam::Lifetime(LifetimeParam {
-                    attrs: Vec::new(),
-                    lifetime: l.lifetime.clone(),
-                    colon_token: Default::default(),
-                    bounds: l.bounds.iter().cloned().collect(),
-                })
-            })
+            .map(|l| GenericParam::Lifetime(LifetimeParam::new(l.lifetime.clone())))
             .collect(),
         gt_token: Some(Default::default()),
-        where_clause: None,
+        where_clause: Some(WhereClause {
+            where_token: Default::default(),
+            predicates: exist_lts
+                .iter()
+                .filter(|l| !l.bounds.is_empty())
+                .map(|l| -> WherePredicate { l.lifetime.new_bound(l.bounds.iter()).into() })
+                .collect(),
+        }),
     };
 
     let mut field_lts_split_variance_outlive_chain = Generics {
         lt_token: Some(Default::default()),
-        params: borrowed_covariant_fields
+        params: borrowed_fields
             .iter()
-            .zip(std::iter::once(None).chain(borrowed_covariant_fields.iter().map(Some)))
-            .map(|(borrowed, prev)| {
-                GenericParam::Lifetime(LifetimeParam {
-                    attrs: Vec::new(),
-                    lifetime: borrowed.lifetime.clone(),
-                    colon_token: None,
-                    bounds: prev
-                        .iter()
-                        .map(|borrowed| borrowed.lifetime.clone())
-                        .collect(),
-                })
-            })
-            .chain(
-                borrowed_invariant_fields
-                    .iter()
-                    .zip(std::iter::once(None).chain(borrowed_invariant_fields.iter().map(Some)))
-                    .map(|(borrowed, prev)| {
-                        GenericParam::Lifetime(LifetimeParam {
-                            attrs: Vec::new(),
-                            lifetime: borrowed.lifetime.clone(),
-                            colon_token: None,
-                            bounds: prev
-                                .iter()
-                                .map(|borrowed| borrowed.lifetime.clone())
-                                .collect(),
-                        })
-                    }),
-            )
+            .map(|borrowed| GenericParam::Lifetime(LifetimeParam::new(borrowed.lifetime.clone())))
             .collect(),
         gt_token: Some(Default::default()),
-        where_clause: None,
+        where_clause: Some(WhereClause {
+            where_token: Default::default(),
+            predicates: borrowed_covariant_fields
+                .iter()
+                .skip(1)
+                .zip(borrowed_covariant_fields.iter())
+                .chain(
+                    borrowed_invariant_fields
+                        .iter()
+                        .skip(1)
+                        .zip(borrowed_invariant_fields.iter()),
+                )
+                .map(|(borrowed, prev)| -> WherePredicate {
+                    borrowed.lifetime.new_bound([&prev.lifetime]).into()
+                })
+                .collect(),
+        }),
     };
 
     // For `field_lts_split_variance_outlive_chain`, we may need to insert some additional bounds
@@ -726,11 +717,11 @@ fn expand(
                 // so we need to add additional bound. This bound is okay, as the invariant lifetime
                 // is the longer living one, so arbitrary shortening of the covariant one does not
                 // violate their relation.
-                let param = field_lts_split_variance_outlive_chain
-                    .lifetimes_mut()
-                    .find(|l| l.lifetime == prev_borrowed.lifetime)
-                    .unwrap();
-                param.bounds.push(borrowed.lifetime.clone());
+                let prev_lt = &prev_borrowed.lifetime;
+                field_lts_split_variance_outlive_chain
+                    .make_where_clause()
+                    .predicates
+                    .push(prev_lt.new_bound([field_lt]).into());
             }
         }
     }
@@ -746,6 +737,7 @@ fn expand(
         field_idx_map,
         is_tuple_struct,
         exist_lts,
+        generics,
         field_lts_outlive_chain,
         field_lts_split_variance_outlive_chain,
         exist_lts_generics: exist_lt_generics,
@@ -940,6 +932,8 @@ fn generate_struct_def(info: &StructInfo) -> TokenStream {
         vis,
         struct_token,
         ident,
+        // Use `generics` from the origin struct instead of the normalized `info.generics` for
+        // struct definition, so the rustdoc rendering is consistent with the source code.
         generics,
         fields: _,
         semi_token,
@@ -1138,10 +1132,9 @@ impl #impl_generics
 
 fn generate_drop_order_check(dcx: &mut DiagCtxt, info: &StructInfo) -> TokenStream {
     let ItemStruct {
-        ident: struct_name,
-        generics,
-        ..
+        ident: struct_name, ..
     } = &info.struct_;
+    let generics = &info.generics;
 
     // If the struct is not self-referential then we can just skip.
     if !info.self_referential {
@@ -1307,18 +1300,20 @@ fn generate_variance_check(info: &StructInfo) -> TokenStream {
 
         let check_name = format_ident!("__{ident}_covariance", span = span);
 
-        // Add `<'__long: '__short, 'short>` as additional generics.
-        let covariance_check_generics = parse_quote!(<#long: #short, #short>);
+        // Add `<'__long, '__short> where '__long: '__short` as additional generics.
+        let covariance_check_generics: Generics = parse_quote!(<#long, #short>);
         let combined_generics = CombinedGenerics(vec![
             &covariance_check_generics,
             &other_field_lifetimes,
-            &info.struct_.generics,
+            &info.generics,
         ]);
         let (combined_impl_generics, _, whr) = combined_generics.split_for_impl();
 
         checks.push(quote_spanned!(span =>
             // Emit a check to ensure the type is *really* covariant for soundness.
-            fn #check_name #combined_impl_generics (long: #long_ty) -> #short_ty #whr {
+            fn #check_name #combined_impl_generics (long: #long_ty) -> #short_ty
+                #whr #long: #short,
+            {
                 long
             }
         ));
@@ -1333,6 +1328,7 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
     let ItemStruct {
         ident, generics, ..
     } = &info.struct_;
+    let normalized_generics = &info.generics;
     let this_lt = Lifetime::new("'__this", Span::mixed_site());
     let this_lt_generics: Generics = parse_quote!(<#this_lt>);
 
@@ -1357,19 +1353,20 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
         &this_lt_generics,
         &info.exist_lts_generics,
         &info.field_lts_outlive_chain,
-        generics,
+        normalized_generics,
     ]);
     let generics_with_this_field_ref_lt = CombinedGenerics(vec![
         &this_lt_generics,
         &info.exist_lts_generics,
         &info.field_lts_split_variance_outlive_chain,
-        generics,
+        normalized_generics,
     ]);
     let (_, field_lt_ty_generics, _) = field_lts.split_for_impl();
     let (impl_generics, ty_generics, whr) = generics.split_for_impl();
     let (_, ty_generics_with_this_lt, _) = generics_with_this_lt.split_for_impl();
-    let (_, ty_generics_with_this_field_lt, _) = generics_with_this_field_lt.split_for_impl();
-    let (_, ty_generics_with_this_field_ref_lt, _) =
+    let (_, ty_generics_with_this_field_lt, whr_with_this_field_lt) =
+        generics_with_this_field_lt.split_for_impl();
+    let (_, ty_generics_with_this_field_ref_lt, whr_with_this_field_ref_lt) =
         generics_with_this_field_ref_lt.split_for_impl();
 
     let this = format_ident!("this");
@@ -1585,7 +1582,7 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
                 #field_vis_lub struct #projection_lt #generics_with_this_field_lt (
                     #(#fields_decl_lt)*
                     ::core::marker::PhantomData<&'__this mut #ident #ty_generics>,
-                ) #whr;
+                ) #whr_with_this_field_lt;
             },
             quote! {
                 #projection_lt(
@@ -1598,7 +1595,7 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
         (
             quote! {
                 #field_vis_lub struct #projection_lt #generics_with_this_field_lt
-                    #whr
+                    #whr_with_this_field_lt
                 {
                     #(#fields_decl_lt)*
                     ___pin_phantom_data:
@@ -1759,7 +1756,7 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
                 #field_vis_lub struct #projection_ref_lt #generics_with_this_field_ref_lt(
                     #(#fields_ref_decl_lt)*
                     ::core::marker::PhantomData<&'__this #ident #ty_generics>,
-                ) #whr;
+                ) #whr_with_this_field_ref_lt;
             ),
             quote!(
                 #projection_ref_lt(
@@ -1772,7 +1769,7 @@ fn generate_projections(info: &StructInfo) -> TokenStream {
         (
             quote! {
                 #field_vis_lub struct #projection_ref_lt #generics_with_this_field_ref_lt
-                    #whr
+                    #whr_with_this_field_ref_lt
                 {
                     #(#fields_ref_decl_lt)*
                     ___pin_phantom_data: ::core::marker::PhantomData<&'__this #ident #ty_generics>,
@@ -1876,10 +1873,12 @@ fn generate_the_pin_data(info: &StructInfo) -> TokenStream {
         generics,
         ..
     } = &info.struct_;
+    let normalized_generics = &info.generics;
 
     // Wrap in `CombinedGenerics` because it's ty generics will always output `<>`, so it can be
     // used with `for`.
     let field_lts = CombinedGenerics(vec![&info.field_lts_outlive_chain]);
+    let exist_lts = CombinedGenerics(vec![&info.exist_lts_generics]);
     let field_exist_lts = CombinedGenerics(vec![
         &info.field_lts_outlive_chain,
         &info.exist_lts_generics,
@@ -1887,11 +1886,12 @@ fn generate_the_pin_data(info: &StructInfo) -> TokenStream {
     let generics_with_field_lt = CombinedGenerics(vec![
         &info.field_lts_outlive_chain,
         &info.exist_lts_generics,
-        generics,
+        normalized_generics,
     ]);
 
     let (impl_generics, ty_generics, whr) = generics.split_for_impl();
     let (_, field_lt_ty_generics, _) = field_lts.split_for_impl();
+    let (_, _, exist_lt_whr) = exist_lts.split_for_impl();
     let (_, field_exist_lt_ty_generics, _) = field_exist_lts.split_for_impl();
     let (impl_generics_with_lt, ty_generics_with_field_lt, whr_with_field_lt) =
         generics_with_field_lt.split_for_impl();
@@ -2059,7 +2059,7 @@ impl #impl_generics __ThePinData #ty_generics
             /// Type inference helper function.
             #[inline(always)]
             #vis fn __make_closure<#(#exist_lt_generics_params,)* __F, __E>(self, f: __F) -> __F
-            where
+                #exist_lt_whr
                 __F: for #field_lt_ty_generics ::core::ops::FnOnce(
                     *mut #struct_name #ty_generics,
                     __PinDataLt #ty_generics_with_field_lt
diff --git a/rust/pin-init/internal/src/util.rs b/rust/pin-init/internal/src/util.rs
index 88b5fd8d0886..785b07fc8dd6 100644
--- a/rust/pin-init/internal/src/util.rs
+++ b/rust/pin-init/internal/src/util.rs
@@ -5,9 +5,9 @@
 use proc_macro2::{Ident, TokenStream};
 use quote::{format_ident, ToTokens};
 use syn::{
-    parse_quote, visit::Visit, visit_mut::VisitMut, Attribute, BoundLifetimes, GenericParam,
-    Generics, Index, Lifetime, Member, PredicateLifetime, Token, Type, TypePath, VisRestricted,
-    Visibility,
+    parse_quote, punctuated::Pair, visit::Visit, visit_mut::VisitMut, Attribute, BoundLifetimes,
+    GenericParam, Generics, Index, Lifetime, Member, PredicateLifetime, PredicateType, Token, Type,
+    TypePath, VisRestricted, Visibility, WherePredicate,
 };
 
 use crate::DiagCtxt;
@@ -84,6 +84,65 @@ fn display_name(&self) -> String {
     }
 }
 
+pub(crate) trait GenericsExt {
+    /// Normalize all bounds from generic parameters to the `where` clause.
+    fn normalize_bounds(&self) -> Self;
+}
+
+impl GenericsExt for Generics {
+    fn normalize_bounds(&self) -> Self {
+        let mut ret = self.clone();
+        let mut predicates = Vec::new();
+
+        for pair in ret.params.pairs_mut() {
+            let (param, punct) = pair.into_tuple();
+            match param {
+                GenericParam::Lifetime(param) => {
+                    let colon_token = param.colon_token.take();
+                    if !param.bounds.is_empty() {
+                        predicates.push(Pair::Punctuated(
+                            WherePredicate::Lifetime(PredicateLifetime {
+                                lifetime: param.lifetime.clone(),
+                                colon_token: colon_token.unwrap_or_default(),
+                                bounds: std::mem::take(&mut param.bounds),
+                            }),
+                            punct.copied().unwrap_or_default(),
+                        ));
+                    }
+                }
+                GenericParam::Type(param) => {
+                    let colon_token = param.colon_token.take();
+                    if !param.bounds.is_empty() {
+                        predicates.push(Pair::Punctuated(
+                            WherePredicate::Type(PredicateType {
+                                lifetimes: None,
+                                bounded_ty: Type::Path(TypePath {
+                                    qself: None,
+                                    path: param.ident.clone().into(),
+                                }),
+                                colon_token: colon_token.unwrap_or_default(),
+                                bounds: std::mem::take(&mut param.bounds),
+                            }),
+                            punct.copied().unwrap_or_default(),
+                        ));
+                    }
+                }
+                GenericParam::Const(_) => (),
+            }
+        }
+
+        if !predicates.is_empty() {
+            let whr = ret.make_where_clause();
+            whr.predicates = predicates
+                .into_iter()
+                .chain(std::mem::take(&mut whr.predicates).into_pairs())
+                .collect();
+        }
+
+        ret
+    }
+}
+
 pub(crate) struct CombinedGenerics<'a>(pub(crate) Vec<&'a Generics>);
 pub(crate) struct CombinedImplGenerics<'a>(&'a CombinedGenerics<'a>);
 pub(crate) struct CombinedTypeGenerics<'a>(&'a CombinedGenerics<'a>);
-- 
2.56.1

