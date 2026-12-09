Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859126;
	b=qslWPJ8d5bTeY8wV6t9atTJglUVgRyZabHan2QYzd29V8JbzAlNLMP1iIK3ivaH1+YHY
	 c/+jPMYhbnXQ79T6lOEIXT2898AzjI5L/whUFUtOJziiQ4KY+uLHTj1nSsLQzerGtER1Y
	 0uD57RykSE4tg/V5Va+snS0MI1LMzRbHRWBObupy7cP6EJhVblUVogYJ566QUbjaGiLoT
	 jHZlLy/uSc5OgBJEsYDG+o05DEXMeB0UbngS7/5ZUPExXnjR/ykDkTmodFt3VlNq2pfcP
	 g1H6d2dWwGg3Eb0JPLBXNOu2CbCGRjDwDI37N5G1vvqfYFxEH/KrGY4r/s9CJeV46WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859126;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=6vlzVCt+IHtkseF/3Ru6qsrKZhshYQRnrO0vxIIcAOQ=;
	b=OMHUyX92VeiZr+fhd01wVFn2aAYYCEEQBi1jhL0mR+obRNnsdQLGqLBbQNM684o8/6IN
	 DddnxYjVj+c1Wk+sLSJqnY2z97f0igE55z0y3MAQx6l4pg8a7ijdySHJL4NRQwnIlF3pu
	 czozFtenOdX1lVz+E9R0lLp/ezUZHgiQXeg3nF4bhkMXw/SARlt8UWP8uuYSfY8p5dEz2
	 rmHivQKP7sMPI6re1m78rZH8scwJKWCsj8kflgxUPggi/vF2YWPb3gcTbBk6nPOBmil+o
	 P+KkG+yC655XD5UPiMyBRvOQMKlcBaLA8+LcXKwWsXnMLhp/zTke3gNqaxfXX53JZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=R2Yhi+Aa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zrzwMZs6;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1FB606A323
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 23:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=R2Yhi+Aa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zrzwMZs6
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 34D601400203
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 18:32:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 18:32:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796859125;
	 x=1796945525; bh=6vlzVCt+IHtkseF/3Ru6qsrKZhshYQRnrO0vxIIcAOQ=; b=
	R2Yhi+AaWQcFp4FDDPSOKNFnZ3akdTeaCcPcNBKYYiCidl1wyqjLuJxs2OBI8nHg
	jbulkbhXuGmMh2R+/TC2zGYMwJFbD59vkxgwpSpRUdz678zvhRUzQ2kKlECwnhck
	VhKOJKpoqZtg0u5hdoGKF5OvF06nGBtQoE8oHJTm4ZtMHGW1YNskG97U4D9NVNSI
	IxieaABFVDFwWKhobMBPul9dX4rPaxzcMpNH4kKiGYH0vgHj/29g5hNw9MKtK/zN
	E5awgfW+BGKWEWJ1mpBke2VsXTbjteKPMOfXS7Ueq+h0h6xUaKhsSK0fFwRBBjJa
	IVqItygMt6nUf45ay2ppyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796859125; x=
	1796945525; bh=6vlzVCt+IHtkseF/3Ru6qsrKZhshYQRnrO0vxIIcAOQ=; b=z
	rzwMZs6byCOlaLzyG5mOEkw7b8GgcEarDVzW+ZkIRyo2FDYgnNYRy4lDC9YEqIfB
	Td287lWTs1+ci4P7FvD40CZ1fzHXinF8ke4aCV/LDmR/Rtulcs4JI6J3WZQaTQrJ
	boXEn0V+qg5K8CZrIMKtH3W2PIWNbKI4iy/3E9R3LtE4FJWKdP5mvWOfQejD/+EY
	kjqtIm10QurwEZbzoc7LGUW29nedk11CAhKil3lckBywifey1/17fHd/37h4Mjig
	Z/IsI9aOqE3ELs8DKGI+9g2VcwKzZTS8/BgKCY22o2scWgxxaPZFXpbNgL7oLGsh
	FigCU9CFabvFEH4jqO3SQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796859125; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:EwPTYrzZpDQHs6PYwqw9zWnPKjiUWgGt/YBbMw8jpCIAsyi
	0KHGKLsJUCpNz1clRISxp1dg5q7JSGOrWbfl2znuKr8oCgVhfg7H1yRF0DZYq6Nk
	1jJAJlRQZiU1toWTg6sHoaZMJQo0TnorhpdOfxZ+0c5cQQRF7iyQpcaOyqmeXFCF
	7qBk2pWH2/Fxlr7o5UoNZEChRZFhkULZwAAWfT1hhLv/AFN5h1X591+QTB3w5kgA
	7yomwwT/ktxmSKtBRAxGhQiy2QjKiNJB4G7sj31uRfKMOmskiJiRxZvDqZ+i7ozk
	lx76iGCM0pBMJe3s6OV+ftCRQ2i7Gkwide9loyw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gFvy7upbaMgnF7Oac8C5pATT5b01dgCTBtXWRW4FAnE=:ThDNi9FDO0O+Ykj7Bih+jv8DyzCPHNsFmA/lC8QXZCA=;
X-ME-Sender: <xms:9OQZa_5v-a6wqr-F6MQT686hn_DskveKvZmvemyUpqVdMil3HaBSnw>
    <xme:9OQZaxOtfMqexElBaCJpRauOmy5JbiDc04WE4VTztTH_DDiMGjOCuCSQv_m4tHbq9
    uMzUu6qk9k6QQh7tOnNtMZVgUcg4iYXmDa1xtPE0Usm29eVlujm12sR>
X-ME-Received: <xmr:9OQZa4FlDvxrkV3kWvQ6Mh55lTvYJ04zwlwRqYb8QH5_XFx3rVMDOSCbkhvSMMM8DRk2NKuWKhFNSu8BxZHLr8ao>
X-ME-Proxy-Cause: dmFkZTFudpFZFFGq0qPmof+hgB4rQjHwaLv7CYpCLs7A0Ke98GypzPH8ICuCZ/5Ogifbpq
    ylxwrXKX2KafnWAulJ6d45suP6c56LEIu3XW4aBMQSiBrFK5hv5kfOPgvRXgc3tFhPKVg5
    pM3ZmJqefHeF10gQ2GtrNFwWDOuHIvY6HKFgts22PBrtIZLLdGbQYg03ROB6kXk8hHla61
    Ci3pzGoJ95tzmLrGq1KlnIPkrUkgkDE6VKZds0BI4gDdxf3JFiRQChGdCbyb6U6RizHyL6
    UTUWKNGk1ikmgS5+maLIXGp5JwjfP6NpaUJhJcWk+o9++On3c84gBFp7gkVkML8aZ+HWsi
    +WnLr05DgO8JD8JjvWCtGajlnoObTUMTuc/ysocz5SkDquJDALyHiuDBQbmvZFHH1EQCcQ
    Rzo+fn3d03wsGG4I6Ovjho9qoun/tVY5fKETDhzRaAfLbjTlJwEqdVECNV5VnkFQtkNxXU
    yJaYLBTyqkF2nOmf/ow51zWVhohYBXY4YKMgUaMSgfRycGeBXi3Ng9jVI80m6JhgyGeeHq
    i5Tu79l0I9DvB3Gyjb2FBYdyjnkKHGxtQYxDaqpJ5/CQUq3JRvic+3jY7uuoTa6qnju6Or
    8yA2lHV1FS93EPUSW4DyIb00j07deD//pob+Pz6cnlYZFrwbfkxspDqaBKdA
X-ME-Proxy: <xmx:9OQZa9Tcg_vWCDmdK0WQukYy8IeTAgAmcMt-fr7_nwBQxSf4i5YTMQ>
    <xmx:9OQZa4Qa3b3BD1qMq9Wtxut9Pkq8TV-poqoSsd2PjthHPgNAC2NtRg>
    <xmx:9OQZawe7TIkA35LazkwBOB7ahQ5x4icFZzRCN2INsGUGLQANKQtpGw>
    <xmx:9OQZa8ee5-7GLEjHk1zbeVR7Moz4EGTb4gcUR__xVpYwq2NgpAmGOw>
    <xmx:9eQZa2npZStG5375aiQSY4Df-EX7VaRBiZDpje00TSBozKTnXYenQJI8>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 18:32:00 -0500 (EST)
Date: Thu, 10 Dec 2026 08:31:57 +0900 (JST)
Message-Id: <20261210.083157.1122059051737850989.tomo@flapping.org>
To: gary@garyguo.net
Cc: miguel.ojeda.sandonis@gmail.com, tomo@flapping.org,
 aliceryhl@google.com, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org,
 dakr@kernel.org, daniel.almeida@collabora.com, lossin@kernel.org,
 mbkchelofficialdev@gmail.com, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com
Subject: Re: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <DNG9U99Y8UTC.1OMHG1YBLQDMH@garyguo.net>
References: <20261208221032.3473486-1-tomo@flapping.org>
	<CANiq72nwo02QVMeMHzivE+GqUbLrWrw0mUSY22qV4U_-4aUkRQ@mail.gmail.com>
	<DNG9U99Y8UTC.1OMHG1YBLQDMH@garyguo.net>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 14:28:34 +0000
"Gary Guo" <gary@garyguo.net> wrote:

> On Wed Dec 9, 2026 at 11:54 AM GMT, Miguel Ojeda wrote:
>> On Tue, Dec 8, 2026 at 11:10 PM FUJITA Tomonori <tomo@flapping.org> wrote:
>>>
>>> This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
>>> Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].
>>>
>>> Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
>>> and a KUnit test.
>>
>> Applied to `rust-next` -- thanks everyone!
>>
>> By the way, while testing it I noticed that in x86_64:
>>
>>     for i in 0..3u32 {
>>         let r = kernel::warn_on_once!(i < 10);
>>         pr_info!("{i} {r}\n");
>>     }
>>
>> warns three times, since the loop gets unrolled. Perhaps we could
>> improve that by generating a non-inline function? Something like:
>>
>>     ($file:expr, true) => {{
>>         #[cold]
>>         #[inline(never)]
>>         fn f() {
>>             $crate::warn_flags!($file, true);
>>         }
>>
>>         f();
> 
> That'll defeat the purpose of having ASM-based warn_on_once. Perhaps try to just
> add `cold_path()` on the failing path and that should prevent unrolling?

I tried it. cold_path() does not stop the unrolling in my setup
(LLVM 20).

> I think _once in warn/print is always supposed to be best-effort only, so
> printing multiple times isn't a too big deal -- and I think C code has the same
> issue; with the only guard being `unlikely()` that prevents unrolling by the
> compiler.

Right, C has the same issue, and unlikely() does not prevent the
unrolling in my setup either.

Miguel's version warns only once. The change is that the warning
points to the inner function instead of the caller.

- Before
  WARNING: [true] drivers/block/rnull/rnull.rs:50 at init_module+0x50/0xff0 [rnull_mod], CPU#0: insmod/9

- After
  WARNING: [true] drivers/block/rnull/rnull.rs:50 at _RNvNvXCsex9BBqEVn1F_5rnullNtB4_13NullBlkModuleNtNtCs2OFc1tBbM2P_6kernel6module13InPlaceModule4init1f+0x1/0x10 [rnull_mod], CPU#0: insmod/39

I can send a patch if we want that.
