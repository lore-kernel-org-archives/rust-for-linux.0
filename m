Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080172;
	b=dELZ8EeQiKT75gs6pvpCpkAMfwkvPWb2VqIH/KSCAJzmjNaKNZMzXcoyffEYDG/CSKrY
	 AMXNcGPN/qhruGcbtq+8ulAd2CLIRmCcRvGfah8kxgWVI8IakNXm+58CNWvUKXcaebBiU
	 peFMnmnAmud6jx/0eFvhTgxc4YHuQdnY4vFEqqnA5/l+jW0Y4zERp8wQr2uwE8tvQBKON
	 uxmQoD8e5PKOmQWiQGeA5rTXbopa3pnQCLpo++rjCzZCFJ7SJ3BRgRTk7v+u51mZr2Cjr
	 OoMuFmaBuH+y+6Ng5DlWMhPoWxtvh6Hc+N3+AYLOPYDSRqGqmDlmITUxFOQeF7ELD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080172;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KBYEFOP2rReyP0fCfiz3txrKz8RRSckGau+W+B2uTyE=;
	b=xAULDHGkOA+M4fNbeAjKGk2LcO//oRcpxE/yM9xKZEZOKiPAC3xrh+FY4Q0vqxuF4urd
	 D4ekSJg6TQOijvtMPWKif++EO7ZtDVAFO6WYcDlN1NgvoTflyWrVDAZUwDNMDIT+WtaDY
	 cRjRdoKmT4NJzpwIxh9CNKPq2UBzNVNx/Jlj2jLMXfqYh8mzC0k7ZKX/FQRz1vwZzOAP1
	 A6ajQJtUeXurKJh2Iv24FER16jUnhaWDSsmp+j0RoUzuJzDteH2+nzTQeQu/1Kgxgc4WS
	 4KqUZRaH07SOBev95LLT4B3pkmIwOp9Rq+0Y01PDssTVeAWMrNL5mwEM06bYaPfQdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=EDebtCeF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1o99gMmd;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5FB606A31A
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 23:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E5FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=EDebtCeF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1o99gMmd
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 370CB7A057D
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 18:09:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 30 Nov 2026 18:09:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796080168; x=1796166568; bh=KBYEFOP2rReyP0fCfiz3t
	xrKz8RRSckGau+W+B2uTyE=; b=EDebtCeFer2pDspOVpCBA0mg6tq5ux5EFyaqP
	Hs4GJ+dGeuXIBTysnBp6oL1WP3h1zVh9egHKc/6J89ehAs4O4nL3426tT6riUEOL
	5IruJG7X6LZ5SjW/NMq+LVHUHI078g7u2v72lkncctc2Q0yX4fkw1v+KepkjI0UL
	D+/AdCnSJd1XuOnd9bRTl9wDDR7EhrGU7BFFR8iKK9cww9flm/IFoHuEn6kf3ZA+
	tFgNzaOiI78VrI9ybnuf6hrXCWvoWbqHiyR0MFJdLkgkNZ0XytAjX/EFJKcl1ZrD
	gTTzTJcttX7GQNf7aciRKcTJZS1Y2jM8mZcTbM2Xi3Dj+2VbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796080168; x=1796166568; bh=KBYEFOP2rReyP0fCfiz3txrKz8RRSckGau+
	W+B2uTyE=; b=1o99gMmdLdJSIQ+8540FwRt0hZKB0xpWoiQpsVfTztF2ncPa6W+
	Yh7WJV4bcntuqXAYCSm1CPYSBKhGjdSYjXloOScCR6OcRMoK4VuQN8WjIia1nemm
	w6nZIXYoCiF7Y1HHtOmQR2m6bp/i1DKicuyfOkGUHQdpTpd58ZbEfnADzlRWrn4N
	4LCeuQwI9FTUMs3MctOWC7b6oQ8/HLvm2KWxvyX/yvDv4V/LdNRLGu+DBVRUPXJf
	KiGRekcUQBWgW0ovFzpIfAoiibZMt1sewCsh9e1lLMN2O5elvzbm+ZcsRC2DnMNw
	PFjto4ZASCw/jAgDS16zP+vo0RDgG3ZHd8g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796080168; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:KxTeshhSuK/88rX9v0Toevy6nFoNH7vdID/YnonLIr71pzT
	X1x27+xMz31yeishCNik+4caWwaf8vUFEq4s5D1gMeOlKM6sQoyaq6lyBiaoMZ4O
	ybMu/ptPMmaZAsruJoXB67eqAQIKvVTRJ82ToLrOHaeTiGPmRJ9MizhiEpkcdNsF
	DQb8ma5i/3eC3XEsvd2UjnK9cJweyRS1lDyQ69Kli1w+GXKzVixUZO5tUfFW1kr0
	doIZKYzcDdt3O/roJJowPF6UNrNeUr4fPkqc5P/jtYzLC9aYKRFIs6Mxo45436wc
	VYWbNLduSSo0UU8rbjDz82ZuR1SZb0RV84qEizA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:mz5EW1q8tPRMCXyUDif0xMKVLvSjnfBdanqgemPe2fI=:jtjWzgzWd1WudnuIueW53xYUVVryscRDvpwK8+i1giQ=;
X-ME-Sender: <xms:KAIOa8CORXqspVDmSRjxp-lqH5GPw-OvvOWBm7TeeGk_Wq4PdKAgEQ>
    <xme:KAIOa--6iNrHFM7fsZNqu657F-oC1fDK7wgvP9JSX4HFCMEAC0kLEPW2BKr6loh0W
    xQFEP6_MY9FaN9kQUXyS8G7o10-IlzvfCdLSP_raSLd686WTPRn2EA>
X-ME-Received: <xmr:KAIOa_XBYduoNx4nFBI9HG7DTmnluPvHD_olVDiNtOJYJzzv64Vjp23KUtNlie_f-xLiA1250m0ZiskM_tM>
X-ME-Proxy-Cause: dmFkZTFZoDSDefbxUIKJj97R+E8sLe7Kd5M8OHzsLpLVUo3ughd++IS2A2mysshlOI6TRi
    7g+jKGVsFHJ9q1cCtmGDa4pqFb62JuwT84X8VyC3iavD6om87eldHmObMOaX5xYVsiWsnI
    c+YcS1CeDx8F8DlWkXvi++Lhu88m71xWMoVUAOE8Wts3NcZcfb8K7ZR9DADarE7AAESYeK
    eSRpeEbTbC/XNrdfrFo5n73EVK8yabzVGkhWLGWgGtZ9QH9/v/VDc5eRvxqR9+sLYlLkr/
    K2x02fmVTLDfMxCs9Dudo5I56+DkqxK16kUvsnZp0xq7IpMSgSNFe9xASoeecAfI0+g/RY
    QYp2cffhM5FLndUAIrLRhkRbVd9qGp8aeOWcRR0fWTzaU4p/15iJ2IzNZQpEhnTHJegumN
    OfjDrQ1P2b3Su4WLBfVY9q4P3Jea+duJLWjnk+FMqodC0R36buOgBsBmsR7pZgVvsEP6px
    LlSTWs3VI8rhbaH/fS1fcOhUnBbSBH2Z4ZEZh7uOWME2f4Upr14VJuYC8c2fxTVsPrlDu4
    f5lrENmQdhCjqQfuW95n501ADNZ92j31iia/ZDscFx0G0PVQj9Zxl//u1D+p5ACQAwb5kg
    YdRdW6e3zmoIGSe/PNKsrwpJj3xJOprRo8h6K/XDV0JvoQigv47asHsbCTog
X-ME-Proxy: <xmx:KAIOa_KCT9dPKc5FjQArAVrUPo2NUVfaydb4sQXJTJHQ8iADCva6vQ>
    <xmx:KAIOa7A3Q8o9k9CQX3iTR6u0vz8r2ObMn54L6Q7NjgDMkKN_y3kGZA>
    <xmx:KAIOa3E1miykPlq6EPymKeFFhoa3YweGoGvSu0GfeLY6Cz48rLckNw>
    <xmx:KAIOawLPKeCFgJXItu-iN8-T8CNRQxACxixFiTgJdCEU7zM7j76VFw>
    <xmx:KAIOaxWS7UYnldDJEsf0u4tfh-hw81uPR_sSK6KW6gQfttC2mIWTrCgk>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 18:09:24 -0500 (EST)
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
Subject: [PATCH v1 0/2] rust: bug: support WARN_ON_ONCE()
Date: Tue,  1 Dec 2026 08:09:12 +0900
Message-ID: <20261130230914.739923-1-tomo@flapping.org>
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

FUJITA Tomonori (2):
  rust: bug: make warn_flags! take a once flag
  rust: bug: add warn_on_once!

 rust/kernel/bug.rs | 128 +++++++++++++++++++++++++++++++++------------
 1 file changed, 95 insertions(+), 33 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

