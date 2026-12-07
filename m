Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667444;
	b=qS4kI1PZgvSjcOEOyAmMolCP0kHhiv+0i7eBq6O3OO4pYZDtVVqMag3NELPu2f/3f5D1
	 9BtC+7P6TXzrce+8sS7pQphpiA6gYtOuX2BZlPwhRoWi+KFVfdqsGQ9og+PSA0zSzOd0c
	 ua4cxg7E44BLDRBXSK9FdeCd+EFWax00EBFZ/LDl5N22M2z88F83G+Y8uwX5QwePSbJ8H
	 MavJWWoPhBfxS0JOf9FAshM045FRyk2fw5dQIVeILuB3nYZFo91DYKC+MiKkEVl55Zg5J
	 WW1b50Dg68sR0eF8pk9mRUjrrDD37D23yrys00QuprPPnNhBn0VQaKCAfJ7XcdzJ0jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667444;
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
	bh=sAXSmwlWsgNbDuEDyhOmh6CuMYhWz84yYpGquEfCcig=;
	b=qfsrtwG2gXvwLRY+Q+zH7ApPv8Zzi5651xe+s36pmr7pPs3lzgycp9zYoekoYRgpkaDY
	 JXY8DhEnv90pSSXEQCjvmSo+cs+Gl0DOQPOT1g/bDsnvfPqiKTCzBR7zErzpq6gLSP8y3
	 oQjX608Gv+j27J8G+XA3kdKxcUyRoY07Y/kDoiJj9+RXAC8b6tJ70+bVaROk39FqxKF9z
	 Uo69xhemKsUyvO8tQGbWFJleICslSroT0GJdztIp2dKJW/Pu6AAiTxJlwclM+SQW2Iy5s
	 m5V/HOuZvTaFtmya4g2rs3Pr9fV5d+z1TIQYxb/Ejdpbwk7hCAVNyfcaNe0lUPiSxlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=hTnbb4kh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.101.88
Received: from CWXP265CU010.outbound.protection.outlook.com (mail-ukwestazon11022088.outbound.protection.outlook.com [52.101.101.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5963606A33A;
	Mon,  7 Dec 2026 18:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5963606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=hTnbb4kh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YitRKGGbuypxTJi12lUr4iZyt4Gi9Ol2bDvM/Ek68HPehbZMPBPhcjHwoXnr1yfpuRh18nSmJTVSrS2iD2WPVnFtspD75gfCYxgpwTFa7qYeE6/sTdM6uVsQqV7QvchGCgo5yWUJ7O9GXtyzZlste8NWfngb9t7rvSrVQQebOKZf6uT97ZXEo5lGrusrXiZNsysb/WRAKeu3VKBQfjDrnCP5goRyjH9GgyLrSxaCZHO73nZliWc7ht4ENi3dvD0PTKnb8Ewoa+74HAo3GQGCsFLhHAEE6wxpnq499oYKnRDXGXRxinEmFR1oUyO3NJf9FFqjsZC4hZHBwncQXDjQuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sAXSmwlWsgNbDuEDyhOmh6CuMYhWz84yYpGquEfCcig=;
 b=YXuR+lLnYv1isE+AjhP1fDNDnGIVmZyePzhSvGMJjzoQzi4qAqOaVFaH+Jqg05J3U+W2uTAlNa5Xr+2oL5392fSthz6MQ9PxQLwnCE0REMkfxXXnFIzFNWWaPakkv+nTbHXgxUZSUM/WJl3UaNM4LRe0F/XNz+p25nI8FP7+K1sc+Q8sofwzxmtro+ljHlaOcEw5Va8yuRmWkOKCsQxC7TzwXgMMbQkJOL45B1sgLRpG/oKfdPbwY8e3zyPCQAmjGyIiej+w5bOYqyExz2kfnqP0/KyoWZvlL9n7Q36ggtY65/8AJ94s4quiiCRoyP2hCFk7ArXtiKOXP4zuVaK8Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sAXSmwlWsgNbDuEDyhOmh6CuMYhWz84yYpGquEfCcig=;
 b=hTnbb4khOne/ACLy3ydh7L5o3ETkNzNIKt/56hsFZQdsQoxU2UI+Z+G0rv7NF3PMHGRvh9tVKotvCTE3+TE+lC9ofzHDCkpcETE3OAicIbQHcXZh33YMK+oNsScUHqHbM0NKKc2Q/kWQJNwfkObMqjAEyfhkbo/Nisz9dErdJao=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by LO8P265MB7831.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:3b3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:17:20 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:17:20 +0000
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
Subject: [PATCH 1/2] rust: pin-init: internal: add `new_bound` helper
Date: Mon,  7 Dec 2026 18:16:50 +0000
Message-ID: <20261207181653.1574957-1-gary@garyguo.net>
X-Mailer: git-send-email 2.56.1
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
X-MS-Office365-Filtering-Correlation-Id: 545f1786-6f96-4a1f-3547-08df548e54ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|23010399003|376014|1800799024|10070799003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|921020|18002099003|261102123227099003|56012099006|261022105027099003|261022113327099003|261022115727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/sUEIpIRfb0hcAAFtVgWdXwlZ10SnBjnyYeK9yaxpTQNUFrn5B8IBUojM8/E7daa2CGLUDjOwFpwO8SllUCEaYqmd0B+eKhjPSad0fWRt1eMvOv5OwuFgCwqdn8gIT4cQXb9lBu6MDNJjB5aBiH158i0B9gHXh/jUc0Qa5L07FmS8jGSPOVSbHBPdCGF1OJfnhi3RXI51eHI3hScU5KtaxCi+B/onhJWsiriE2Fj7coUCp2qyruK4/Nbw3yqJRUho315B3G6iez1nt5iDY86M62NjHHdEwIPB3hiq8HS/B9FOsGbmYIpteV/HWYEWER2gClDZdkJGOzqXGViiGE33/iYey2d5hGG9toZf7JyflvANBdFtDH82Bg5TxjU9T52OL7kuCL/sEPpd4b/UYPhG+0+wHOdQztC6UdfWw01UF5REf09O8rWYdU3m/dEnOQelPfzCq304ql0ItKnY53vp0nqg5V1txUlLbqbjpNpg0p7/2Bkdp2wajtpa9l7kaXk0YTklsBYje60a/KgOg3nzvqLnLs2Rqgbft6130+sg3bKcUJOR308B18Krcr21pm1z1MrCnLUejLqEzCHdG2XmjETBkae79prM42DhbSxnVaHaNZ70hEuq9Ifo8NESjAIjicLtBxDeHZUEXt44UUOE8/9L63zy+rbAlmT14kl6wE0W18Pc+Oe7Qj7iV/baCC1T8IxzRCG7WjJLu0HEpmsBw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(376014)(1800799024)(10070799003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(921020)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261022113327099003)(261022115727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BU/WjgzLlJ7LcaS4q8Nwkltr5HQOuBsRPpmvRdJBSwL5x2w9llUoMlGPTxql?=
 =?us-ascii?Q?uFGkWnS2MAXCsQMn8rNmajmg64TM0RXezkeKvcDQ77uZeUq1TLXwcLmFkANX?=
 =?us-ascii?Q?QhIU6XxDe9h38Ui/ZMsgHI0oDvLmmUqwvEzbGa2/WOQ7pgxFrT2Ej5ai4JE/?=
 =?us-ascii?Q?O0zNRE8vqzoM+ifgzzI/sVUX8k7aha1wphS2ulByGHRTe53gwR9yD694aiEQ?=
 =?us-ascii?Q?Hbt81CUxpCXc4njiXtJGqhN+9UJaIxJdXvmTyFVSwOVAN7MDfcpD4oSqnUbM?=
 =?us-ascii?Q?bExd0qnYCd6S3dHNWZqjsWespC+MRenfVJoaWjRXTG2wGsI389W5VayL4lPs?=
 =?us-ascii?Q?qeZ6SNBLvlnKlwcFg+0vozLj4DXKeWZ57VqQ9jte2/6DCXLcWw0W38fCJMxF?=
 =?us-ascii?Q?kLx41aXQiCiYl/1EuohIrHyjssFckhOGVQFeB+gBG1WL5wVyOOLqlBjfvX1B?=
 =?us-ascii?Q?wOEEuirAWqdocguLsWvfbCy9mIGqBO5J/UCAFxUDulX39jgPJgzQDLTV7ac5?=
 =?us-ascii?Q?BlOIogp+LHiqSUbDSwX8nIbroh3RHrmCOx3Tpz+N/2r+tMalZ4hLgzpa4ioY?=
 =?us-ascii?Q?XTeIcm+AicgBzibA3pyQp8fmVCY+ZzH2+YHDz4w3p8C4tf02X5/YdPF6TLeg?=
 =?us-ascii?Q?R8IW8MmiXFPteplhjmczGuR5WFXvQkw2mKLHgk0r3L0Pr6aPtqIUO1hgBuaA?=
 =?us-ascii?Q?fF6JyzSZ+HFTgoiDWehNSyW6HCQjw6KNAXwb7ZEAMNrYqGLwtQhXlH6C9NaA?=
 =?us-ascii?Q?7OANUi9Jy/6FtQEPaql49r1rLBWAk6AhF0xRI2S3RAswMajTE6qbyzj0KHQH?=
 =?us-ascii?Q?15NqIO8Fw1hCbldeVBdp9EZY2hMrtV559ygHFBObpG8bN+iElR4Zral3IIa6?=
 =?us-ascii?Q?CSiDp494RHoibKG60uNNsFtqhZh7N2dfN2JG//F3qz8d4+BrwMHBBuEuGgqk?=
 =?us-ascii?Q?ku1dt2WoF/Tmc9WS0k7F11zlp+M6po3mtU9ZpIOB5sWp4DaNXLteTU5r7UR9?=
 =?us-ascii?Q?v8VbYDANssJEqtLHXm7CEmFiWiZx4ouM4TByT8+9eTmY7uHLxm9x5/bNSSj2?=
 =?us-ascii?Q?ndJ6ZM3LT3E6I7O0D4QDeecCkE5AlHgQRKS3z0dMdaygDQD31EU05/4VUSpX?=
 =?us-ascii?Q?tco1wrqz6BfWX26HGeqpufTltHjYg9kv8c/Ytz/EoN0RcNHOItiVHtkRDqI0?=
 =?us-ascii?Q?sLM5Zq8IHCg4PQtMadS/nO9CQhPP4FbteObcilFGI++hnBDKfIhoSdzauqpl?=
 =?us-ascii?Q?U+cxxkFmmQQi0tGkckdLaXPbYRVHaa1qKjGIc9xbj/7aNPwO6v3KsZ+pDzIA?=
 =?us-ascii?Q?h792SFr8NIKYx/zquTJ2YzFWwIUsB2tarChWhDNGW+DKLbbFr4OmuWaV3quH?=
 =?us-ascii?Q?qp2Ag+kWx7M37PgHK3JO/+X+RjaEUh753DNSooaqgW+kBhl+E2VucO2e7WGM?=
 =?us-ascii?Q?lm0JE7iwAxcy/Wby9pgRDN2rhovJUzSg2pWSz5NX3dVgfIAjm4qggRiafb9Z?=
 =?us-ascii?Q?XK87fihC8bjwC/nB62IXIm+IhNhoT34l6wXJWAeqaT1ErGsk6WXrnIpzfsX7?=
 =?us-ascii?Q?uz9Ir+IG1MT0csPjknf4KV13ssnScQ3pnVEj/S/WFBvzvBLnPBCyvfI4A0h0?=
 =?us-ascii?Q?SZb/03SFIXztm+rIKWlmhw/rJWccjXJ5vYXZ8iLWxpuucHFLBh/UZIJotUlL?=
 =?us-ascii?Q?G3yiZnVmEJoN71mfJG1C4BuWuqO2g97lcDkV7RYo3koNpJGdiJcYQdPtu17M?=
 =?us-ascii?Q?8Ne7RAhVvw=3D=3D?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: 545f1786-6f96-4a1f-3547-08df548e54ef
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:17:19.8500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3T1fHNsLkMRza00rBdccbofzpUyvivW0McrFLpTGR8yxnSgUXzdMbknuXYoTSchNhEJu7U+wkT3oVUk8uuBc+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LO8P265MB7831

Constructing a new lifetime bound is a simple operation and we can save the
print to token stream -> parsing round trip by just constructing the
desired struct. Add a `new_bound` helper for doing this and convert
existing places where `parse_quote!()` is used for this.

Signed-off-by: Gary Guo <gary@garyguo.net>
---
 rust/pin-init/internal/src/pin_data.rs |  7 +++----
 rust/pin-init/internal/src/util.rs     | 14 +++++++++++++-
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/rust/pin-init/internal/src/pin_data.rs b/rust/pin-init/internal/src/pin_data.rs
index df1de7b27e1b..8fdb02ba0f3a 100644
--- a/rust/pin-init/internal/src/pin_data.rs
+++ b/rust/pin-init/internal/src/pin_data.rs
@@ -601,11 +601,10 @@ fn expand(
         for param in struct_.generics.params.iter() {
             match param {
                 GenericParam::Lifetime(param) => {
-                    let lt = &param.lifetime;
                     field_lts_outlive_chain
                         .make_where_clause()
                         .predicates
-                        .push(parse_quote!(#lt: #field_lt));
+                        .push(param.lifetime.new_bound([field_lt]).into());
                 }
                 GenericParam::Type(param) => {
                     let ty = &param.ident;
@@ -687,7 +686,7 @@ fn expand(
             field_lts_split_variance_outlive_chain
                 .make_where_clause()
                 .predicates
-                .push(parse_quote!(#lt: #field_lt));
+                .push(lt.new_bound([field_lt]).into());
         }
 
         for ty in field.generic_ty_captures.iter() {
@@ -703,7 +702,7 @@ fn expand(
                 field_lts_split_variance_outlive_chain
                     .make_where_clause()
                     .predicates
-                    .push(parse_quote!(#lt: #field_lt));
+                    .push(lt.new_bound([field_lt]).into());
             }
         }
 
diff --git a/rust/pin-init/internal/src/util.rs b/rust/pin-init/internal/src/util.rs
index 55ac0586cc56..88b5fd8d0886 100644
--- a/rust/pin-init/internal/src/util.rs
+++ b/rust/pin-init/internal/src/util.rs
@@ -6,7 +6,8 @@
 use quote::{format_ident, ToTokens};
 use syn::{
     parse_quote, visit::Visit, visit_mut::VisitMut, Attribute, BoundLifetimes, GenericParam,
-    Generics, Index, Lifetime, Member, Token, Type, TypePath, VisRestricted, Visibility,
+    Generics, Index, Lifetime, Member, PredicateLifetime, Token, Type, TypePath, VisRestricted,
+    Visibility,
 };
 
 use crate::DiagCtxt;
@@ -280,6 +281,9 @@ pub(crate) trait LifetimeExt {
     ///
     /// The created lifetime has the same span.
     fn from_ident(ident: &Ident) -> Self;
+
+    /// Construct a lifetime bound on this lifetime.
+    fn new_bound<'a>(&self, lifetime: impl IntoIterator<Item = &'a Lifetime>) -> PredicateLifetime;
 }
 
 impl LifetimeExt for Lifetime {
@@ -296,6 +300,14 @@ fn from_ident(ident: &Ident) -> Self {
             ident: ident.clone(),
         }
     }
+
+    fn new_bound<'a>(&self, lifetime: impl IntoIterator<Item = &'a Lifetime>) -> PredicateLifetime {
+        PredicateLifetime {
+            lifetime: self.clone(),
+            colon_token: Default::default(),
+            bounds: lifetime.into_iter().cloned().collect(),
+        }
+    }
 }
 
 struct LifetimeVisitor<'a, F> {

base-commit: de3ce3f41460fab915dd10d2beb098789ab7f38c
-- 
2.56.1

