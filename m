Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767847;
	b=4yIoCcRUCnAu9qp9eT07JEbSFZm6/iI9mYQirNYmpxBTassmxDV75lmwyzkTYdUAiQrs
	 QvFVzhFcdV36EsArObnw7gKSpO0Y1Bjmg9j6X2Pe7vj6LLu/ftmeq3ykD+ESNDZJqcEYc
	 Q8Hvlajho8cCw9EmLpODwxlMPTj3RvROXOWO/RMiH5ynFVKMNzIJUkjiE339ij+ExAwY7
	 Xh6DKr94bA868FrvE54BLOFUOud6EYFkjdKptZN5HSaYAaFMd35HM4lDaZmK9HpLHQpN2
	 Acp1XfDL+ydVvCqn5GFpzD2H9WTPtCxZspdtiX84ndiPdXXW0a/GeKf+SL/uesQFXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767847;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmrkPSIW3rvHL/oquJkvNVe5jk65Ias1RTFdrkOd2Lk=;
	b=ep3yzoOVyPv6A18lYGgzjP92WXO/IHXbz6o80F91C1N9o8v3sQmVoN/W1EvTKGxBiCmv
	 p4+YikJ318kzYZCBUmDK2s95puBxJaFklpStEN/K761iFG64YLCm08teOlSx5ZKMpTDPH
	 1SHIabMUfzCWdq4c8jiRQuJGIMBIxJLLIyRuDyBzzhMI5D4WlVuBOgIZw51cnWNQjanFp
	 Cer1yc3p04p1dbVnhzK0YwqG912Np0ulCmr9/YuOr4Xnx2flKWEqmUrVpAiS9WDtJEFCy
	 AupWK3zy9ZUrRVQipyrKlEE7AuEjt50J5OmV4GBw4Ar9ugJMM4aIN5EiY+JicJvMg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oeAW6hX5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yNAmodF1;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A87606A31D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 22:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=oeAW6hX5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yNAmodF1
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 8D8A11D00282
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 17:10:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 17:10:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796767843; x=1796854243; bh=OmrkPSIW3rvHL/oquJkvN
	Ve5jk65Ias1RTFdrkOd2Lk=; b=oeAW6hX5C2WUbUQgmmFFL8kK0RE3ArM9JJ3km
	p8kvzcaimap1veOeNWST1FuEbGKHa0DlkpRrH8tZhsz7Vkw2WyzZCdfuarbBpp+H
	H+jQkbaNhkaoqdP9Q2BDCsOcS4ndORcTY3WINm639Mb6MxvpAkFpEYqlFM9UMmsZ
	pM8ndjFCJVTLZYO542I/VKz6LrmZTViJkaEinWdbEjUNl0l0VysX1HKYRkyFG014
	zh9Ecx+ziVafA0u1qBnwQyktEgauVU9XvU8nqC+8eQrFri5tHm/nzB+tSrqqrLaM
	i4NnelelwjPJnXpImUe3HEOP3Pb6SJ974/yqpDdt9ScXO0sEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796767843; x=1796854243; bh=OmrkPSIW3rvHL/oquJkvNVe5jk65Ias1RTF
	drkOd2Lk=; b=yNAmodF1HLp+oifgbQECbcVB5ExwRYzNa36Fl3DEhMwiOXKhgL2
	LUqmkYMDeM0U2SHg0FXzH1SuIq3W3HR4TvZjQaetnrMR4SiGXQFjg/iZUohD9Mrz
	BaLXI+k2zyUe34zIpUPzzmD0z8AqPEjXiLSyvWSOdIuU6U1pYgyE0epoC9OqkBhy
	NaPoJOfvp1yobpKK4ydKTfb3ebHfWgL3mugN2f2TIuAnkgqzoxwFNTqj2rJR1Kq6
	yFKcE0pBWj7t+Ct+On/jkAudRonH0yFC3Z/1z1JrGMo93SrtOnr51zL+lgLD+9oZ
	uWraTEDL4hHEZKZaiE5jAO2dXrKyGsRFAwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796767843; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:ZMmzisAnRYL37mWMvxjfsn1/3/kBDhymybXW+WMPoPG38xj
	rU7/sCOPDzwOH1CRPAzki0Tle49E8imm0e19rgrQeCuieb5vgx1wg/RbaYJ7Q9eS
	90Ltsrabaz5QEeQmv9irQGYDUmwISOjiY4g40cq0W8o20WHSZdOohFdR8nnmJREE
	+W6XZgbZz1AXRT9No4HDDUR5lJp6RK1CoCVLZ2CWbOMchh316vLoDSSZfpEb0qVe
	PdOyM8ohYB+isO94tS3JGm1XlVFbMlSDDJYNiLWpBaeMeOAynOBTVKd8YKbESMaf
	j6228TTuMyKuUapYZttBkci06kIijM1PHyvMvKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Jq+KpjATLBSyVkShwv1UeB4Q2oBwTJg1+D77JaAT/04=:baEKoZF1cxKI5Ov2CeTAzRsYq7iOfOOzdKeNWaxKmwE=;
X-ME-Sender: <xms:YoAYa1AL47k9oDlyyIpxCBPJVw8s-bhSGNFXOif4THDhb3r2oxMDHQ>
    <xme:YoAYaz8kQCMgdsWEKriXjbctgy5aGsj28qr-JrMyGIJJ0MlVO36lm6Og-SXcbHdeS
    wsX_yK5x5GlQgaSYjzYv8xZeCCCO5ZcOLDxWsySzaGtz5CF1VuihFV1>
X-ME-Received: <xmr:YoAYawV51w9Zlf2GMT5AuSwDbIskNVmoxgL0wHjjkGqUV3tHuKLzEudR6IKl-d8wt7MSvv5mGJpqHgTPI9g>
X-ME-Proxy-Cause: dmFkZTF3cdzfPEGbFGxzvGrkcDo8zTPIyTr573a4bSnBOix2N1mGl7hq2mYPCg5btBfoZG
    mFO3MWnUzkCJU2z/nB3qGTrNbsFtNpDishaloSVARNc7HWAt4WoJiKbWhcJl4gVTpfJ5Aj
    hrpFmss+ZfcBrapJb36CHX6HebvifAWz/N4g6TjSNEftT+9o4+oFEn14f3k0eljd7RcSpK
    CJiuKq8Rb3IYNJmuiZfn49Krv7y6TIr8mcVnI+OAVbn6IU3dISyTEmRpPE6oY22MDLQE/+
    UkUCB+Vcv2IKJ/BEpd3I/y+KAM4kZsQay01Ibdw8Eyf2Sv13urC2iupvNCaC+voXyX8uce
    ncqTUU/5j0oFOH3a4BLmysfeObolEP9znEza9mzJcaFOreU+MRL7V0V6xOmARjlsmVYDuT
    QgEKNwcp5H9RhCX/YbKwJkaEjps6hNXwENVAiazo/pPmtjOn+/Yth7bsaA3hGrvb2k4OwX
    YnKTU2BJiM0CBZSOLQSSpRmIZZ7aENGsNvKpo+leRvy4puDfRwBHO9PtjPX4/IizDuuSTu
    R9IZvINV8PB6vNl94Gp+UopfEGtlczzfeZnppc9nHb2agvnV2eLWDjkLwJ/mEu8bV5SeXm
    dNjrNMV0Ha/9jY4cV4JqNqRGMDMliASk43CYIeLzd5eKC21PfyR/Jo9BzlBA
X-ME-Proxy: <xmx:YoAYa8LUppKYH22HhrTmlxjSbXHxT_cxo6pF3LEdHqGdEUCb1x6Q0g>
    <xmx:Y4AYa0Dtsc2afAGyPQ08xgAJ1JP0lk8I5M4Ktwt29oWwovKoMn37Dg>
    <xmx:Y4AYa8HjnFqMZKcAzdB_3SpeKZUC4YHDdZXR3cbIbYcXA_5vv4rK9Q>
    <xmx:Y4AYaxLnqfHzvQwvkM16uz7JK7OhElUnTGwXpOl9m6LNc4QwH4M74g>
    <xmx:Y4AYa6X6NGqP6PfAsr_bPWleHdSi7RcSyL-SIS57G-VybuNCAka1v7o6>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 17:10:39 -0500 (EST)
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
Subject: [PATCH v4 0/2] rust: bug: support WARN_ON_ONCE()
Date: Wed,  9 Dec 2026 07:10:30 +0900
Message-ID: <20261208221032.3473486-1-tomo@flapping.org>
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

Ran the KUnit test on x86_64, UML and ARM.

[1] https://lore.kernel.org/r/20261130141543.3699023-1-aliceryhl@google.com

v4:
- Rename warn_inner! to warn_on_inner! (Gary)
v3: https://lore.kernel.org/all/20261204231941.2321126-1-tomo@flapping.org/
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


base-commit: fae204399adf2deb4d8a2cf9975aa6dea8fc75c2
-- 
2.43.0

