Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994194;
	b=nrsiauu6UWC2yAMrcfstxFM1DGyngPv/OPmqlIkziiaLb58izWc9NEWF5I9qsVFG5I84
	 a0wlfDjCIrdI4epWQdwgoQvbWGtEDeBqVHpeXWoIGu/aGbz4SMkFJ0IkN4Hgjps6uIZR5
	 vXRvTrhEbh5J7d4DR7UEdKn8zrW/N+WS0txTcnwkARlob0DfB/Jr1/OH9j2/tPGkE/DBn
	 aNfHy4J89wzXpelQG3KLqBUGn69afpof/EuGBXpchCKshX0IdgYFdn/kbDla59yft7dae
	 Sik3799Ahgbh6iw7IjJ+sMUp5V9dKI9b2bevOJsubvLd2mVvGCnqy6/sOZqcgpFQo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994194;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=;
	b=5DlkKC5woMXcar4okNnvLaLRFo7vgikDfm78gVTOYWR9aZzKq5q4WjunCy7Uj2cqPncY
	 J6BZ8n0Kn394g28rd/2tK/CiWwmXUoJ6Sz15x8nDFrEM7nChlHe8DFE11cfbitxPhAjJp
	 R+chYMwrX+3aZPOLug9QzEHj7rW37WRDQgCtiH5hjp8io5jKqiFvSMjheRB79YqOXjfTI
	 LPN71pjpQW2F33xfSYQnxKsKVu37+nJLBMGcsmVn4eE9gFMT+cqJBA7dlepixhjP8N3SO
	 kSbEGvKbCIL4QRAPOuySJKAgggqwmWdOpyjjsWuKqqT+KyjTZjxCKE1xG1F4RaOfsSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=inSfpe3H;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z9bZljZk;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405BE606A329
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 13:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405BE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=inSfpe3H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z9bZljZk
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 5C2791D000D7
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 08:03:13 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:03:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796994175;
	 x=1797080575; bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=; b=
	inSfpe3HHVJELl5sV3AssLYk+fo23S4RcmmnY7qKUav+Q0ucHSwiN0hqWSjwSD7A
	rpDJm5lSNDe1IpjmocNBbWaOv1LSzKqyisklHBGxWAX8aSbMBZHkyNa9T6CRZprT
	KrzKhRovh270WKJHgX7l+IQHFR5qwTLUE1Vc8OGqKneEYIkMxzUukMwLcrBkm9fj
	UYaNlY1a+Kf76H57Zepy/fKU6M+wCg9HjVu9MU/kJrt81nAYYuQLwSQEiKz+TkkK
	DlZmGZiQ945XU7H2S24sQFiBmiBgAw0mUpGagiCWOaR89z5scfjAm1uoJXJhWXiN
	rY0v2GfATvQNWE1h7VBGOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796994175; x=
	1797080575; bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=; b=z
	9bZljZkU/9lFXyjJCf6IUgeEPiqBiAw7aiP3Dg8BeYviKqUsIPV5ocaFElbOTj5v
	ND1mKuGucai17GYSd0iabj3c03WKPXANYzU9ctPj+POBBfHBvab5uItOqo44ix2o
	G5NscsJhUYXbJTe8IJL46W1lUSIJMK/OqJLy2EHgoIMFtdTv690YSj9KZUV/aPCP
	tEOjpuVdvE3OPKB8EUnri99/Dx+TLsQV6TtsdYTxCGd1YiSeRFZHqWHFeT4nc+f6
	iiiv+ZXG1AgnF7pqxgU12iGcofV38GatmYSfTlUagm9GDb9DLn2mmnNKemg8Qe96
	uglySwJ7IJXhePCTEeytQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796994175; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:dr9VTQ4bo55rdVBCNMIu3BzpbpcJx64DNjLX6aqYkfPG6WT
	63cGplsa4rNu1I3yHQIRqItjCorFGqsqpwd+0gfklijeG31m5TQMJIy1NF7Jseil
	tnfWokm5YRJk7kwhiJS9k5SJ83KHe9mFqfWqN0JM3cEWCU+bdERTLREISVc3stYr
	kvhRH0JuOyDyePcvNU4p0M5Fh6WTvw3/niSOqp4dafm3qmmC15RBhmavKd57mA79
	NJgkgMUZIfegLl7tYAeJD1xp0ghsJ3u8oklVrnMCsOKjJoIw6uf28vimFBwJN7mG
	XMbUJ2FPL7wUa5YZz/zz8z0XO5I/uK8x/m+Oi3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bJXnKqVp7+4p58U8stfggLRnEYEwJ6Gl19tRSDBXhZA=:xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=;
X-ME-Sender: <xms:d_Qba5KerdW6yM1HrGe9IoaoV0YNZ8-6ppoj842CacoYLGcezSFBTQ>
    <xme:d_Qba_-Dip1qTiIuuLXIm8jE6nZQJNsgLvmlrRKOdu5OvFX8N3Wef54QDxCSSlF60
    jNF13vR3Q3QJkslzMdY06DFWLfpxwQVLnvEI0y2Pf14qYXwdCH0_H8>
X-ME-Proxy-Cause: dmFkZTGGeyVvAdV0RBXLBZIMP2r+nOtpuVuG4xZWYYjpFbu97Agu1EXSHwmk8/QHz+Zexg
    RQlYFO6T2jpUif4rdO3xbIr+lWLIC1hAIRWAwRkMI8im5wqSzo/YQpzBbzcQOYIMSfKhzY
    94SK7CKiVket4BSu+IxpPCnN3gffTMwwrAAy5VuZWcAoGxHeJRzlaVpOauyy8cAA9YFX3q
    iHySZUXLObagWRojlUnUw3uvoeu+9QbtBu0SppMAT5Wp40yNx6W7CeCzKrZ/BvP2R4KXg2
    5Izve9ovSCGhxtWDxoh7OP9OlPaimIo4jtdRQs0h7j5ZJoXmr4XP5HJBehTGDi59S6yMRP
    r/WSJmzYPiHLcGugEx8eYRlQA+h/gmDcCT/3QWoBJ45pifkCeLj0oztk9dRt2JJgdiIEPh
    4R7B0Zt0evhDMi1bFa7VSrZfZ5pTaqIC13Y+mZvd2cQ/sOcb3gxP4EQ4OGys5mHqUHFFS0
    5MzZGD0wdnd5dgRCnRfgrkY2x8FZGO/UtOcM0eaDzjWW94aC9ePvvYuA5lZcHmfiMrJua4
    fnicm0YD0JXnLB/otj22F8Tfr9EimWvE0sa4dSURKeSTWCFglOjYzJbz0riI47xcTmkxgq
    QQSSrWPOhusl0T+Bz3JCYF/YqwRozodhXjxkBlbCc9+8sd8yBzqt3L5AdtYQ
X-ME-Proxy: <xmx:e_Qba74His6iWGnW6f5-1x9Ryt1_0NHxrrYzZb4oypGyTQtR00EdKg>
    <xmx:e_QbaymbPm48zk2cM2JZEqGT9mAiBtB6EAVVPYefg3kQC7Ac7xg0Yg>
    <xmx:e_Qba16X2cTib9kAUrUeHlKqBJx-4CQvyKU1bzP5S752yt5t7DIyHA>
    <xmx:e_Qba7_curYXbE4Ryt0MWVMC39unvJ08pFDjD_KrVIaeitLr-FTKoA>
    <xmx:f_Qba1aIWtcPA8KCMdDrjIkEQF6gL4l9JiKYZumDwAWg9Ff4xaiQlP5k>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DF3FB32A009C; Fri, 11 Dec 2026 08:02:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArHBddkkM75k
Date: Fri, 11 Dec 2026 14:02:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "FUJITA Tomonori" <tomo@flapping.org>, "Miguel Ojeda" <ojeda@kernel.org>
Cc: "Andreas Hindborg" <a.hindborg@kernel.org>, acourbot@nvidia.com,
 "Alice Ryhl" <aliceryhl@google.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Boqun Feng" <boqun@kernel.org>,
 "Christian Schrefl" <chrisi.schrefl@gmail.com>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Gary Guo" <gary@garyguo.net>, "Rudraksha Gupta" <guptarud@gmail.com>,
 linux-arm-kernel@lists.infradead.org, "Russell King" <linux@armlinux.org.uk>,
 "Benno Lossin" <lossin@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>,
 "Trevor Gross" <tmgross@umich.edu>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Julian Braha" <julianbraha@gmail.com>,
 linux-kbuild@vger.kernel.org, "FUJITA Tomonori" <fujita.tomonori@gmail.com>
Message-Id: <7534e987-91d1-42b7-826e-d97cc019ee88@app.fastmail.com>
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
References: <20261211120006.199386-1-tomo@flapping.org>
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 13:00, FUJITA Tomonori wrote:
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
...
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Acked-by: Arnd Bergmann <arnd@arndb.de>
