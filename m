Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173372;
	b=Sh3ZBASwUPaj4b36EsmbJjKbSQ1kvXIbQVGo2L0oz7xJk+hX/GJbEmDO8qHk1+k3sZzS
	 n+PKpg69rQk+zPLTUF6LKJIpVskRfOEAgHpR3k4YU91C0uOhSo79JGCVf5myMBD3H2eAm
	 fFmvW/tr3nOE8p1V7UUZ6yBBcYNsp1FSSnq2cvaN9iUaah163VAJkCu0W0HBnm8VIclc1
	 njk1VjzaJgTteF3PzlTeWnzn0Yzkynitw9ixbawrVLfdyG4zc+TmTvALf0lhV0crIEBr9
	 +doXYV6u+suV53bAehudk61PP2S0Uwc4bE96utdNdVmOy4DhsntnD8Itwr8pZey2dkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/rov47oHcgKaucBLOeeQ9afRaND2BeJmcdl3G6fUkk=;
	b=vOcbsYqhaSJWJwE7BzvGANk8HtTuDKLJ/ok77g58mw8WXpiznxZgR+f6Bh1PkdvehdbP
	 LJ9oE5jKxYY6mzCweQFCfSAc+jncgFWg9uUon1U4pUV5uCBWhmqe7MB0d8mAZgnveb+VQ
	 hatzzLn+7ojYXCLepWG74DuYY90fsUwwSd2ZUOxAwhDMirkTchyckay90RIVNW8JAZSEf
	 u/tuNvTsKD3hgcvs10l7BnF8IQlzM3SwxeWFM3ZyQbADezNqavn60w4TuBuHNm+yRIOKi
	 YDL/ho7R0UX0e7b3oR16XXWlZ4QeYbs/BA46I9Z2gJoxDOfrEBDmtwITjzIP0ivV0dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=hGCMO3lF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NsG0ZFUE;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D2C606A322
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 01:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D2C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=hGCMO3lF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NsG0ZFUE
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 722A81D000F0
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 20:02:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 20:02:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796173369; x=1796259769; bh=b/rov47oHcgKaucBLOeeQ
	9afRaND2BeJmcdl3G6fUkk=; b=hGCMO3lFGPZBd7OnHk9GGVntmPyYFOd8OgM8x
	mgxXlOkzsJ5UubwtNE78v0fLAIMzjwWw8vRFoV3zEOuhyGZpAIJVsQkEVqL61GUv
	ZuLs/jKJTxwj/hfsNLZGM9sOmwy3uMEiiZIKzI/MLw12RELPQPVDRHg+7v30YTxN
	c3Fk9OuvGQpQqwHVkqKcd1dq2i8X98xz8MPJgojAqimkwvjsqs0zCXf1Y9B5WSVr
	+zpTb9omLndSTA/Oyi0NmtCmIVVGek7wOtJPEIImmsDO+r3z9vk5X88TPGeuiGab
	8cHlNDvCDr4qds5h217CO673GDKNDEfoha+2O+f+ER0QjMHfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796173369; x=1796259769; bh=b/rov47oHcgKaucBLOeeQ9afRaND2BeJmcd
	l3G6fUkk=; b=NsG0ZFUE8WnbLT1RHiWTfJVJk8jqFUcRfV8ILbQ7rKf0wZXeKkI
	JPKMivW+e8h2FbYcPZ4hKIhftnuK5VmiYjZskWl5AuvvO6PptnhK4Hp43QhqoZGj
	FlFgbT97w+c1AKJRau5gy2zcvadgxFKXr4lE2+93O7Alt1Vc2MGaJ6PPsL326ghH
	lwBHFA22ITNRvHg/BZmoTLyXYBdUfb6cIZmDuudxp4BwDRqTlU4+9ZBihba0WJmu
	WTDeiUvsTuNTvCXoSmjeb2DjZTUBrcG/H0j8q/0Zx9OeZeVcGQGft4vrB0xGcI3Q
	mOoyEtkmm74O11pFPKR8X8fAfFGXoNHmtVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796173369; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:Bnq6hA5G7GIUVGEeqxoBoKQbsi0lW236XIU1Rmmy0hVWw2R
	ng/F6eKyCSs9MGvKZci57jsW38QA35AfWXIvSeRBnJ3ItSYAcul9EOtb++z80w2H
	bmDTLTP0E+MYGIpbgh/Og8rVyID03JfAb24GiD5mjPBfpqcEj7HQBExSrar0eUx2
	t7LBUAJNPmE9hHmhMas0u/RejWPShrZt1qWUKydHweU1IxWWZMo0iDg7jljUasCh
	V/1vB/EIgD9gcqViHMXl4ak8xPGnKkHBQ0KaPRddoEZ/A3u0quP6fh6GJTlIEJws
	rnxdZhowui5MWP8Ia1OfMUdr9hjJOaSZLDiCg9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:mTe8iRoibI2qCeVL7PFejm3A+1u9kS24ywKRTz6BsFQ=:ND+O6JokNjMhJcUEhSwm8WvOB3jIK5KLi7uzOm+b9SE=;
X-ME-Sender: <xms:OG4Pa_7LV4c_QQF7P3J6j05owBah_n-BsaqSlCgokp9GWGd_hG77Fw>
    <xme:OG4Pa1WCegeell-HyVUZXhzrxeeMawRI4ybpdMj3eOMIKKXX7IxcgDZLDyTFv_Vpd
    6wDFQ_kaWFXPU3-P4n1aeb7Cwuk_oxgfcEhWdF4Iajchs1CgiZ44jk>
X-ME-Received: <xmr:OG4Pa2NMgX1zoWnCAR4X1UG4eN5zeDbuRwU6Q2dht-IcgCpsPCj6pXobRp_evBj26Uy72fVbDJUSb3s9Yog>
X-ME-Proxy-Cause: dmFkZTE9VqVL2RWtSQMuWncSgo8/GRWdhs6ssCYY50JelmXPw12ckz9VcB2b7Kg86xnf5v
    p5fX3w9k+f+08Qf/SfAzJv4Uqx0fTX3+K7Ylh5+UJw0lbNEzqROFSbQnNO6nialfl8hKjQ
    kIiRuRHK6P9KQ3EnZz0CGRSwtM8y64lTsFjIb5Od8eVY0IcmDbOBTc98pdnI0q9tv4fETo
    Rk22Lc8yx6+c3WTcjJk/bAjJzMqJ4HBkD28hFEh4+9F/VxNU5P9GT0IbR4PCe/iYlXDj8L
    04S7V3tqLKwskycejl5Pcyrn4gXDQJcH5SBfCCdUR2c6cdRje/49aU7Qq/WgmsP6ENk4TJ
    tjkgHSsfVAvI1RKtBwKzi/ATy9XZJMyQmcEx0aicpvsdzYcpzMyUEtDcxVfeqmKIhYcS5W
    OW082dkMQ2P0/B6iBA12J3HtKsPVKxH0y6E4bqzxid9KNgE1pNxZTPWSYbnYey0RuFBqTh
    51RmTqjV7sSGxWq8kuazvNnhEMKsU83pYZFZEIiKxalTkJMCn9+1wjbu9oaCWiiklWZPTh
    H5LRLVpaAfBK+Ghv78dsY9CwQRXbLO8ziDKT7dFN+C1f0hSEbzuqOEKP+syuJ2C6zLKZXy
    fgS1wc0tXpR6SQnJOWBp/Gas5DaDiyUXb+vhKWIRPOBo9wdvwvcXoYaeskhQ
X-ME-Proxy: <xmx:OG4Pa8hHhDbNrcdYc9sOq3dKHBpyWUtHxv1YGEV7F4BL1u1Qd7TOLg>
    <xmx:OG4Pa85K28Ukk5qLrkreGBcn8aKi8sQ50YIfHl8USlzEvqa8VgLBRQ>
    <xmx:OG4PazdNL5G7RKLxtZz0zeRFYgoh9lWoH8Vb2OoLMyk6JIwKYxsysA>
    <xmx:OG4Pa1DSiEUpswEWAT0r5CI6--uyOy6tbewDQBk6Y6gt25aZZqaUPg>
    <xmx:OW4Pa9OtqkbiHzaEzBkCOlINRUsIck1KJft0BQJkJLZms9aWqS-eGBOO>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:02:45 -0500 (EST)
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
Subject: [PATCH v2 0/2] rust: bug: support WARN_ON_ONCE()
Date: Wed,  2 Dec 2026 10:01:47 +0900
Message-ID: <20261202010150.1202355-1-tomo@flapping.org>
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

v2:
- Select the once path at macro expansion time instead of a runtime branch
  (Gary)
- Explain why a WARN_ON_ONCE() C helper does not work (Gary)
v1: https://lore.kernel.org/all/20261130230914.739923-1-tomo@flapping.org/

FUJITA Tomonori (2):
  rust: bug: make warn_flags! take a once flag
  rust: bug: add warn_on_once!

 rust/kernel/bug.rs | 92 ++++++++++++++++++++++++++++++++++++----------
 1 file changed, 72 insertions(+), 20 deletions(-)


base-commit: 82d8023ec40420ed61d7a96a173ef862741f1753
-- 
2.43.0

