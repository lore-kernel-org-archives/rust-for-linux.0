Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026464;
	b=XzARCHfE+5VH92/3TB3RNvCnf2hgSAAHCWxPrERuYYtDCfOhko8vDP73xUvaho/9EfuZ
	 nVGJc74bKBtupc/ywfPSJI7m6GuL3rcV793IHVs+BQyD6muP7puOjvMIvgjzXok31LQLt
	 HbPkbTwKbarlfkIRKVX7k8Co1mJmauR6pvYIiKVMvXuVE5PuUE8NeRBNDsaCiNp5AU2nH
	 mu13MqN60C2gaSAL6txb31FtdNIgBN9IYVGjxEK2V/SQUZfvRUi+SrP2R2AJOBVB0MiH6
	 +c4d9/5akU7wclZCNa52ItRJfnDinGmX/cHNuOGG7ixURpbFctQgTh/Z8G86yQ4A8sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
	b=ptxoLA/16MV/o15YLaVlP/zEpCJ7kub64Hs5gfcxAF7wSokWsgpveJs4GxGEcop3kxea
	 GUDbUH5Xzk1HSjBtxS1xMdBdwtyoLrw9BFFxakYBHOe11YOgC2FTx2hUjP7Wl5i+cPo/7
	 bpenLikz+Q2mo+TOBSNkaPPcT5oIu551sbfEC2PysMwKVzzkIkuuFg7Xo18rre6MPn61i
	 Vve1WSCK59HPJmB3ENsfJal/3sAtDMNhAmP9eeAPWqZGPG783et/1BjG1YTSfz2zRv1uo
	 8BbIabJPpGJPu0BCHsxUbHEnxqA/nspFntvfKhpRF/rQye1pz9wfxEouCVdtzeAk29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUS74twr;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB484606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB484606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUS74twr
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f22a8515eso874351785a.2
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026463; x=1796631263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
        b=HUS74twrDrRwkHhjfDGa0bNL1thvcmSxBrlyPgYq/eApzwxuu2c56i1aqEVOY8TCgM
         lfb+OBFAQuU72bz58KbdoUvrp4koJokMFW3oLDHGSwDCWJy6TS6T+qEKz2Oj+vOGl+H5
         SyQsj+1O6E0bVRr2KA5rYI8Xk71P9Y3PWFnP71PQalkaJFSG4FaY+uuSBTudJj4hdz0C
         rKdK/4PAGk0dcKQdex2prQzP972VNeDK7d9WaVDYjKilYwI8l0jAZVt6jAMJt1SrrCfn
         jmQ/SaWwO5rxoGAV/dtDvdO/Nphl7uNjRZf0RvW6xoS1X48QHvHTuuU6LwOgFc6jomtD
         egKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026463; x=1796631263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D7QO5lOgk9XEYJL7llWrofB03LylzFG2W9+WX54ElRQ=;
        b=fA8njR9FsOjDdgZBuRiMZyNyNNbQbVY8SdJwxYB1u6KeyEZ1mBL12yclbSicblDWPT
         f8UDI3dR09oQwi3gssBKHNUvgRxN9SzRw+z9M/IzP9jhNstAAvKWgaqaC9GPD6xq2tT9
         stPFakPrhE1kuPavBe+jZe6thgAFzXdaYhN8Uz/cfhiVMor8WrIWz02GRBuMnXRQL2hg
         ND1wZPyTz4eu2vXOKfp6rNznlZnoQgK1/YeqxzR+PlUEiZZbTQzxc4Pea76nXhqVUoXg
         ipRpJh/Vl/rqpg0YlVjkM0oE1lP/p03i8aAG1VkUHPfHcShBL6weeUn1iwfynIqkih4j
         mQ3w==
X-Gm-Message-State: APuU4Z99u0GZOfJvUlLMDk8+IE/GvdAW56dmy0SGGEwVP+TvBMdv2KvC
	NTqIqisqcQfIDVQrtsL9Y4UgbvetKVzcfCf9GOS+WaIczuTN4cnUBx0APPA2MjPs
X-Gm-Gg: AZFdTZcQiKA9TDNWOUGTzms3PveMZagwd0AJkG+P74nVTC3NpYnugLt4YSscRcO9kzG
	b7XERI5pYzJjZTXuddKqcKV1pUDYU87gzanmcID7yvSy61InYPinqacfKG/O8Jjw4YBzNvszyMy
	rj29wd5tIMtKSnrNF8BpyEVfDRm+lD+dH2SkZjxXnjqU7qMDHcHt8HGIgM/j/RoyArF+73sRQ/N
	qGwM7w7pJ8JO2+qHrydUuryiKoX+JXEH5CHLIHek8WSxuLlDexYpRk9Jq61s8nJ74v1rTdYAn3F
	kc622f5+9uwM2IwKC3Tb4nY9Ww5baiJ8uPhM0B/NRGQAdC5DskS6cAAsW5o07yhYQQPGJApli97
	tNZaKE/T2E/0iHGOcBzUhrXkN/Ye5WlfepBgPyFTdxq1gpxE13HXgbrY3U62Lv98JEhINqFdhAU
	ROjmG7jZrBEG7Up7tjjnM0pO+ZoS24lZp8Oh5M/tDXOIkx11RQs8A57AIQJ+RskChppe9wAHQ6E
	KZBpgB6ZAhLEKhERKm6R/Q0KOY3ciKm9kRiNj43AoGUo/MZOxujI9xK73LJdwO3DqeCzzbshkdH
	1+pzVG9UT7oxqv/wm7E3l5qVdngnbcYUFjQU4x6EoaHaF7UwtIilbnBPazuMHb0V4A3CPnil8DT
	fIa8T9TIw8PF4IaePVcK+GDYObNvyH4NLDiiX5/xMAuv33Q==
X-Received: by 2002:a05:620a:414c:b0:949:2ac0:2a32 with SMTP id af79cd13be357-949ba96e760mr6411915485a.26.1796026462880;
        Mon, 30 Nov 2026 00:14:22 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:22 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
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
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 2/2] rust: io: register: implemented overlap flag inside register!
Date: Mon, 30 Nov 2026 03:13:58 -0500
Message-ID: <20261130081359.158313-3-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130081359.158313-1-michaelkongboming@gmail.com>
References: <20261130081359.158313-1-michaelkongboming@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Added overlap flag inside register parser so it can generate bitfields!
with overlap=false to trigger bitfields check. register! default use
overlap=false but user can still change it back if overlapping is
intended.

Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
---
 rust/macros/io/register.rs | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/rust/macros/io/register.rs b/rust/macros/io/register.rs
index 420c3ad052..4422095787 100644
--- a/rust/macros/io/register.rs
+++ b/rust/macros/io/register.rs
@@ -23,6 +23,7 @@
     Error,
     Expr,
     Ident,
+    LitBool,
     Path,
     Result,
     Token,
@@ -32,6 +33,7 @@
 
 mod kw {
     syn::custom_keyword!(base);
+    syn::custom_keyword!(overlap);
     syn::custom_keyword!(stride);
 }
 
@@ -67,7 +69,7 @@ struct Reg {
     ty: Type,
     array: Option<RegArrayDef>,
     offset: RegOffset,
-    bitfield: Option<(Type, Group)>,
+    bitfield: Option<(Type, Group, bool)>,
 }
 
 impl Parse for Reg {
@@ -77,7 +79,7 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
         let name = input.parse()?;
 
         let lh = input.lookahead1();
-        let (unique, ty, bitfield_storage) = if lh.peek(Token![:]) {
+        let (unique, ty, bitfield_storage, overlap) = if lh.peek(Token![:]) {
             let _: Token![:] = input.parse()?;
 
             let mut attrs = input.call(Attribute::parse_outer)?;
@@ -89,14 +91,22 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
                 Err(Error::new_spanned(&attrs[0], "unexpected attributes"))?
             }
 
-            (unique, input.parse()?, None)
+            (unique, input.parse()?, None, false)
         } else if lh.peek(token::Paren) {
             let content;
             parenthesized!(content in input);
             let bitfield_storage = Some(content.parse()?);
+            let is_overlap = if content.peek(Token![,]) {
+                let _: Token![,] = content.parse()?;
+                let _: kw::overlap = content.parse()?;
+                let _: Token![=] = content.parse()?;
+                content.parse::<LitBool>()?.value
+            } else {
+                false
+            };
 
             // For bitfields, bitfield macro will generate a type with the same name as `name`.
-            (true, parse_quote!(#name), bitfield_storage)
+            (true, parse_quote!(#name), bitfield_storage, is_overlap)
         } else {
             Err(lh.error())?
         };
@@ -151,7 +161,7 @@ fn parse(input: syn::parse::ParseStream<'_>) -> Result<Self> {
             } else {
                 Err(lh.error())?
             };
-            Some((storage, args))
+            Some((storage, args, overlap))
         } else {
             let _: Token![;] = input.parse()?;
             None
@@ -230,13 +240,13 @@ pub(crate) fn register(def: RegDef) -> Result<TokenStream> {
             }
         };
 
-        if let Some((storage, args)) = &bitfield {
+        if let Some((storage, args, is_overlap)) = &bitfield {
             outputs.extend(quote_spanned!(span =>
                 ::kernel::bitfield!(
                     // `#[allow(non_camel_case_types)]` is added since register names typically use
                     // `SCREAMING_CASE`.
                     #[allow(non_camel_case_types)]
-                    #(#attrs)* #vis struct #name(#storage) #args
+                    #(#attrs)* #vis struct #name(#storage, overlap=#is_overlap) #args
                 );
             ));
         }
-- 
2.56.1

