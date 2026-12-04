Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426396;
	b=jhaDedXyTQKU97ZV3eGkG+Z6a9e2qMfh7xtag05WbWg9c+x8bR5iCHWKg42fuC2aw5BL
	 Qr8zKTH9xEerG4DLy4P6cR6a/o/ZrA+UFDXzcsxSgKBy0htPHCLthWpK0UslWyCClxcjh
	 Qmd9lUNeNtBSh2QOUL6H/LN0h/YoWr8+mZZREQJi+48wiaPeJrZAhtt6zHbAe1Bv/q6mK
	 Wc0H+xZSexeo05ts11HsnSuWPJl6IwHkr47H9zlLV5+9FnYYUteDn0BtZQu1XOYWDi9g0
	 oJNGOKxbBerSuDupA/m0EmP76Afw+NWWq/qwFvsA5XeXhHBZi54k02pjUeO/nh9FPkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426396;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8RbqES0H599rcWgGhq090klbqK5ooDPsG91GAXG+mtw=;
	b=zEEpNnvCmb+spR9hvPsrD/eFogQJ7NEhRv7ibcqc7cMAO+o4yBqQrgsFDVoDh1D1ZnUS
	 xOURWOEegQqKv9TxRQDeyp6FJndwV6JzXKydE2HyKMnDafMqDYhM/CQvaekrqjPq9zId6
	 4w2WkIqnzBkXXovDw9eI6bJCR7soPBx8iCs+x+m2t5HxwkpZag8rVvI4AeQrZuGVSpCTV
	 37PmrOSK1FjA6vTxSRc5eK9pS3vJjuhMtECc1RYKkhBBmp9tHJll9E4GKusPKWW4yNeRA
	 qFUh+O3laaOvfB6eatSeiSzEj0YTyjW0CTx9K5Yzq7pgodmSeqJRKUC2mZRlcPlQsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Gn8mzFRy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UpW83bn2;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD74A606A32D
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 23:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD74A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=Gn8mzFRy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=UpW83bn2
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 351B61D000EE
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 18:19:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 18:19:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796426392; x=1796512792; bh=8RbqES0H599rcWgGhq090
	klbqK5ooDPsG91GAXG+mtw=; b=Gn8mzFRyTPlskhjr28JL05ipDO94S1kPozCgM
	qveInrdIYtVUvOxc8qGl0Dab0SanhBN2OVqHmWTTSkboGlhmNFmkGmKn8ZiTbPQN
	cQ67iUPMHGMWNKQRl1ZmGn6nDyoe5QteES/erewcj++JXAZqAL23kPOQ80dj5WIv
	8rEy8rpbEVTcrp5Oz5Ba2Zl+y2tGunEktAVhveJ4TJdOGaZTTkXfre1dQ4hTxVSC
	j60zXzZbBlZcf/p9MkFS1OATo3wavxjI5jPsRA3Av1odiBQ/aIkMrJCaicr761/v
	V9uzRFCZzO48ZID/L5pBIOEcbM0OeQBrrIPK+ukBlDoGahM7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796426392; x=1796512792; bh=8RbqES0H599rcWgGhq090klbqK5ooDPsG91
	GAXG+mtw=; b=UpW83bn2ea+u0a+QcAvewbX6ZjUQfqiREE/qIDnElwm641u2JNG
	H1ZNnyv3YRzUD759nkFsrYNggCHjFa1x34d2XrHick4taSeHLX39Bm/MIK6ZjrO5
	gMgNWqKsLan6VBgWTvqcXKufpWkzlPvp5kND7KD4W9aJ7dBnwJw4jrGOiExK9DEe
	qjT/TIw0eyX+SRNr9S+i7Um24CtstCDJXOrI9x5ZzBEmWFqnVwD/7plLV4yxniXk
	unoAeoMOj0XcN1O6AEPIX6YkyG/hi+H6HPmE/MWZCcVpV2E2mTM4S5hJ25Hzk/qS
	MmrAjGWYAnFsSaTZrOPu2vzVz0OENJBCECA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426392; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:RfsJwg1Ou03UyXNZ5ZoiL0PAEO+t87KLCAjOV4KQIdmVdYg
	ZpFLRuO7VN3I8S+ZtFAqcK7F8HyV2YodRBQQXWbXeMiBUO/usu7klnyQUqg4iDwg
	zuxp72eXEH73lizenfwmHBWaX7vYrs/uYCLjUy8pK3qKsAubRGu925e0KLEshhGB
	ZhUbMVI6Lhzsmdy3IvaWq1taqMWrFH0ezSgCAqXoGEPQRsGSAXIaduKnWUSUsmMw
	P2CnBfq/dM+JRincsKgCbGMcnnN3Wm/HpopjPIGB11A3Rq8ArTQi5oUK6HfmWSot
	iD6cfZ+rJZpNOxrVAnnCl4roUVUAuaaGI3s5KmA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:2WYsfIck0aw0XXvxjUbET+di5gFg9NG8hf0P1/SOBrQ=:E738a42B1hSsCKWVNWv2tA922moE/L+T3KYT8E8BWmc=;
X-ME-Sender: <xms:mEoTa7yEULce46WNFo-9CYTOahXYPiSC9m_TEodCccO8SGMB_mNlUg>
    <xme:mEoTazvfg_0UD89HY6Qyqdr9txBu8gQM7VUF-bp5YN3gVENHxydWPl-DRJRjqkUtK
    N5aMP09X5ejcfhPijKIqA07YGR0tV6NQfMqmUqtoD7zrFd9-0iQw1ZW>
X-ME-Received: <xmr:mEoTa1F-_MAMOjDfiC3kXbaFi-LJeyZpsL81JYYwf0iZnCgAiaNxpXAZ9fKy8ZXplqWRUtYUwMO1epg0Uvc>
X-ME-Proxy-Cause: dmFkZTE3Ao3oMviQNF3rrJ/8fdkGy1IXhdN7CsTitDcblKCCOypq5HAaufrJyaNGd7hSer
    VNrR73m+wsxDGARyqaYaH8B4AUiHVRa2YEtTDUrNrbfmuz3kdFKXFHv5Vi98IKAf7WYgDE
    nN+DiE5dGqJOzPLYW4SQFfglrmYZbuptrHs7ehL8l8iUdvnmC6JFJjtEcdyJ4aPuW8LOib
    u09+cFh2n+dPyalqmBhiO3OA1xgLk1ObtDlvFcFhob21uujTggBQh35y777JyIWcVzfUCC
    ppajQqoruA0jfe3hu2GWt368/Q984m8sKYC0vmF5zsAWhg94tC3c1ULn+aqC0kw1SFGSCo
    Cx5NunLUcv52oScg3aRoy2bh+9j6vU1XP2qL6MONklUSCu97LYXKykeHfKV3WAVJpgL6O3
    FLUHnuIhuwaEeL1DW1VOgvzOIKhBBFrb1B+zZJgpSJkScL+TOBIceQkHN5OuU/LTAO/qBi
    lLV+a6YFlmcgBB2tFdJjba/1sM8uRfkKHIHaR/GKD4Wrl2Hi+CzyJDTp3qauX6FdFdMjcd
    szZLiBW5l/RYNbvBVRNcTxh2afHILkHTst2ZU5OvRM3yEm6GtPwHg0jh5fGqR9RBdpLkGf
    ZXmrlioJacrllTh8LMsGD8fWkZKTbAQ+LRPI6J+ECjGOySdftXgP5KLLromA
X-ME-Proxy: <xmx:mEoTax5ePAy2sL_U9kqGlr96Tk_unTOzxmxHioNdvcJCrxJ_4bOHhQ>
    <xmx:mEoTa2wRllQAHok6JfuLLwi1YxY4NLecOzat7kIcebYh0Hd2Gd2AYA>
    <xmx:mEoTa33Sz0LYFKpWViO9wHufCI8m-iQHG7LVneXvdk5jnOC0qcr94w>
    <xmx:mEoTax51Jq9aBJdH5uBwvvKEUo6QXVQZpKiw2ssXGweF4hhWXJCTKg>
    <xmx:mEoTaxHlxix4O2HL2bKKTcBdMtdvms-NE2iSd78ZgHuMfacACuQvMm3b>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:19:48 -0500 (EST)
From: FUJITA Tomonori <tomo@flapping.org>
To: aliceryhl@google.com,
	ojeda@kernel.org
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	lossin@kernel.org,
	mbkchelofficialdev@gmail.com,
	tamird@kernel.org,
	tmgross@umich.edu,
	work@onurozkan.dev,
	rust-for-linux@vger.kernel.org,
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Subject: [PATCH v3 0/2] rust: bug: support WARN_ON_ONCE()
Date: Sat,  5 Dec 2026 08:19:39 +0900
Message-ID: <20261204231941.2321126-1-tomo@flapping.org>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

This series adds warn_on_once!, the Rust version of C WARN_ON_ONCE().
Alice asked for it for the TODO in VmaRef::zap_vma_range() [1].

Patch 1 makes warn_flags! take a once flag. Patch 2 adds warn_on_once!
and a KUnit test.

Ran the KUnit test on x86_64, UML, ARM and LoongArch.

[1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.com

v3:
- Use braces for the do_once_lite! call (Gary)
- Do not list the architectures that use the bug table in the commit
  message of patch 1 (Alice)
- Add a comment in test_warn_on_once() about why the once behavior is
  not tested (Alice)
v2: https://lore.kernel.org/all/20261202010150.1202355-1-tomo@flapping.org/
- Select the once path at macro expansion time instead of a runtime branch
  (Gary)
- Explain why a WARN_ON_ONCE() C helper does not work (Gary)
v1: https://lore.kernel.org/all/20261130230914.739923-1-tomo@flapping.org/

FUJITA Tomonori (2):
  rust: bug: make warn_flags! take a once flag
  rust: bug: add warn_on_once!

 rust/kernel/bug.rs | 99 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 79 insertions(+), 20 deletions(-)


base-commit: 891145d7e8a02f22dd7715a331d800e9daece17d
-- 
2.43.0

