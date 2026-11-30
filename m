Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033130;
	b=QFEe8h1XSFQJBWaLTYsDH4R5W3591ifq4RrUaH95D5tvV7zGdZEaKu53lb4e//VrzL6f
	 y/yyelU2tykhc9Pkfn2EyZ9bRWj/IDwPau5XxSqNJMIns/H3rC41Qk6tD5D7w3yUO9RZB
	 KRAU5yFz0R+W/VmDl7eVAMUpU68DeRSOxanm76OY/RWpi3iXgMBI8zxE7c6HkSeWBTPS8
	 vk0KMXpLzeG6ThZEbnUw1cB6uaZxryB6g6b8ssXm08TsqFlwVxfz3lEzjopD8aFgGGj7F
	 +insBRJVtYjywJvfEvEnUvvCF9k05VNtHi+nLFnLf2satifN7D5Bss12k9fW0Y4kPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033130;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=b/7nIflNikA3PED+bV5+J2gd8Ej/Z8IYrzp+0Mh/Fno=;
	b=NagmZSCxr1sB65Oqt1e9PsxoW0pDEKb4LTqDNqaljO6GTqzaYfMwT7rh4sGz7LI+tz+y
	 WUjCb25NDQVduW0ZcBzqLDl+5HHgShBb/SGn1BIsK/NDAIWZzcWVo4p5PvrdyCLPPhsuM
	 SJzIjM0yP14rrJRh0Pj45TCZQkE1Mf85FHoNaDCC+gPF7XXlEAWiYwBW7uDuTlHaKcOOS
	 30F5rrTYbENO1KL6/m9n9uZzNc8w+oASaQYPZK8CAY3NG/C/Q2k7svLk0dR4w/cKDalLb
	 j/i83lJPX3vKRpz3FOeHHCSIoIeY9bQyrXuPHkUyuKAnctHIA8lhF+1qm19OZF4N1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=lLxPrGtW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DQeUfkE2;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B104606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B104606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=lLxPrGtW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DQeUfkE2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 76F8D7A03AD
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 05:05:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 05:05:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796033126;
	 x=1796119526; bh=b/7nIflNikA3PED+bV5+J2gd8Ej/Z8IYrzp+0Mh/Fno=; b=
	lLxPrGtWo/SND273iHD1zck2fK21rM6oxcNJM2OaGguOKw9JPgTrZ7JkzdbA5Oz6
	9Q2L+XMEiMZUk5m3rynRCGIqIZjoVjhaI9khHmRt09hE9T/RrKrjYvAcRcrVIn8t
	zb47jWLroBct/R/HzvKFeipJ6e6sdsikSMgrd82cjfauLmBvuD/nSaTet63FhIDU
	4kujI/J8Q3QSfmeYOhIU0GNLTjqeCppMUBb/K9afULJPXz1tCq2jd8DANUZKnayn
	RVa7aAYHO1OwIjUNCvkbJbFDdCO3Flb0zrMZ28HSl0KJWnrosVUgm4nRNTp6Cnx9
	qLvfejHClO8UTdcZj8BHlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796033126; x=
	1796119526; bh=b/7nIflNikA3PED+bV5+J2gd8Ej/Z8IYrzp+0Mh/Fno=; b=D
	QeUfkE2Li0IrR2Og8ie79OFkbZY1RdqZ/chapGleFkR92kB1CPZa48gHA2sM+/v3
	0vSwqo0GYo6udkOLEFqdCkFr0jKUaAfmoGrAXOLOKJkfx2tLrnbbI+wcHEzNcvjK
	tKz0Nc2xi7gUbl+kiWG+VudAWhPjHCXiz1vPnVy0egkymSnKwOPtXr2T4HVkMJhS
	A0oJAAT2D+L6pp0UGBGmn6QJOeUwcbMNNb2inMu7OwY451VZGkqaWR9WoFpkppLc
	fP8QbyRalps33E7b7QY4MnzG6hl94EXT5fX2Hlble3hx2MAvrs7xcSGD4QTX9kxq
	Gz0ka37IPOR6LiAAaJDXQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796033126; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:ZDrMke93E4N/oRZdfCl55T4Es3qTB9naTLiIKVeTl8vppxS
	sFqUfmjJ3PHrW705tmRXXThcVq2zdXCcJQlVfcbnwPq9REdnnMayQfZvAL5qbtSE
	sq9CTOAqH5M6p2+MWMZm7lIiqG6q+TTu331ltud6rqWTvCtViLmySsPbG5dSB9RG
	58irrMSrufOByTzecBjFIuypVPPMW1VHbtk0raZfcVZs3lbNEV2MLPPFMPdGPJbE
	zXysC6jkhsC3vm16iWRfObWQle7l+3akwj8xzLrAUn0ZQz7Xp8jeoqNcx8XkNqom
	CFpgzPOshJ+gQrlbIGwdJGMyUS5vFeDOINKq3TQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0tpZtb8Jlclk2dD07iMvKK1i0Hy8coXVejM6kNUN9Pk=:0bKrKgJRUTS5jI6bq/WD+YuN3cpK4x7IJGoZjqdBAc0=;
X-ME-Sender: <xms:ZUoNa1T-wb_xRiLrnpH8-ptWeEybxiT2bvfJnF-clPsg06ik-vqlOg>
    <xme:ZUoNa_J1lwcaC916xvBpoGfI2VppPcAtHH02I7e6_UW1uTsenffSt1mUw0GlrahQg
    VeT2ySiFyg8Kj12U48squj2DgaMLakXlE27Ptr2cEWTA9pcD1PFVG8t>
X-ME-Received: <xmr:ZUoNa7-xRmX4HyXE5lxXiA4q81JI7ygbF_e4ZbmsdjY59JBsqffMAcF-_tacgfjzYuRdE9bUUlcIFFrnC7kq_SaA>
X-ME-Proxy-Cause: dmFkZTFlkRBpssvgBF9LuEq90B2B2haoUjvvCqgEKn/IWXbibvEEEo3+E007IxZ3BjljGR
    w3YtuFgrkXgnWUCVbA/QjEd4mvIWY/X9tR2Cg6vj41kDE7qIyeFhjty9WPvpr7wV/Doc2J
    QYqEpsO79EG+0Z/ekWX5kHvKsK3qNzbmWO08NLcrqeyw/PCksjF6hJf2Ft0/Nja0s4isVd
    jN3GHzttDPfnvrpkc8WgoWahOLc6w8K9P58nPb06Smxqkx/rG9l1mxW/R+kRtRToh53PBZ
    alPv1UJdVmoOeCXV72HjpNJATYG1zmJciJPaZf/IhlYiphh0zXKLTHOA87J1J60LEmeqP4
    zruLvPiTpA9uVF6/XhfEKCn6tZ35Kv3jOJnlnqHsSdLuVdSIGGLsFtjW1ENiSsFDbGJKz2
    ziI39qM922Om34XXL+joSvNp/YtEtO971MbwyH4s8EGTqZJmWAbCwQG5XwrVqLx9Jz6tjU
    8UUsmfVpGsW8JmbxLik0QjF/DCA0GSoeScDu1z0N9T7DAs9njHKyLPBV3+Tmmsc6wyVuyI
    yea7itgYyNXrCSLBJk4JxpnCzuOKqblAEfemRTcGqX9kBw6kthvhZCbglJAe3HixILnlKA
    rrCDXLA7Awi5IgXgjlXRE8q6wEee8MH2eoWPeeDpOGHklZSJKXLpD/L3Qkmg
X-ME-Proxy: <xmx:ZUoNa5D5sL78dLlTCA_qps9xTw52_BmaSHq74giHWHT5CVTUOAaf-A>
    <xmx:ZUoNa9qmgL3iYXDU2-j1LDhtTYWnx9No-IUKfQvSPUMzP2LFwHXw-A>
    <xmx:ZUoNa6KOYs1laG3A4ywvrPtAfc44J5oZ8-4ggEnx4egltgekFVOwOQ>
    <xmx:ZUoNa3LkmT4V0QsXQIZKp8okitW0dN7g2beg8PrcWjyHFhvIdltK_g>
    <xmx:ZkoNa1K5C0VWX1INJUTZb2Eg6mjCW-eNKo2Xv0dGBVrA21jtSvVQcW0v>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 05:05:21 -0500 (EST)
Date: Mon, 30 Nov 2026 19:05:18 +0900 (JST)
Message-Id: <20261130.190518.1422116437979434220.tomo@flapping.org>
To: a.hindborg@kernel.org
Cc: ojeda@kernel.org, tomo@flapping.org, acourbot@nvidia.com,
 aliceryhl@google.com, anna-maria@linutronix.de, bjorn3_gh@protonmail.com,
 boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com,
 frederic@kernel.org, gary@garyguo.net, jstultz@google.com,
 lossin@kernel.org, lyude@redhat.com, sboyd@kernel.org, tamird@kernel.org,
 tglx@kernel.org, tmgross@umich.edu, work@onurozkan.dev,
 rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com
Subject: Re: [PATCH v1] rust: time: add #[track_caller] to Delta division
 and remainder
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <179570237815.3865922.5425805498685614983.b4-ty@b4>
References: <20261118230708.2599659-1-tomo@flapping.org>
	<179570237815.3865922.5425805498685614983.b4-ty@b4>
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

On Thu, 26 Nov 2026 15:12:58 +0100
Andreas Hindborg <a.hindborg@kernel.org> wrote:

> On Thu, 19 Nov 2026 08:07:08 +0900, FUJITA Tomonori wrote:
>> Delta's div() and rem_nanos() panic if the divisor is zero, or if
>> i64::MIN is divided by -1. In these cases the caller passed a wrong
>> value, but the panic message shows a line in time.rs.
>> 
>> Add #[track_caller] so that the panic message shows the caller's
>> location instead.
>> 
>> [...]
> 
> Applied, thanks!
> 
> [1/1] rust: time: add #[track_caller] to Delta division and remainder
>       commit: 6d614de4288dd9738557b5bbc5be90851bf27701

Thanks! I can't find commit 6d614de4288d in timekeeping-next yet. The
head is still 091dbd126927 ("rust: time: add KUnit tests for Delta
boundaries"). Maybe it was not pushed?
