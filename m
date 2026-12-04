Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427480;
	b=DTW9ZAKtNP5NW9sx82Tg6n0PnJzKFGQUtcX2PGD03npj591kNYLaO1W0FzXXI4mB0MZV
	 kxh1XpXJhon44qLMcQ6VLtPUMyaYo6IHy3N2zqVWJQyYdxVsjGs/Tn4RRItuMRFvK+4FR
	 69m83PDiuUTKmIDsaJF6UkZhalFSkOA6ATx/Wb7fF+gb5a1vU6UDIHLkNr3GQD241+bOJ
	 KtVGXfhXNGStWfxIwzVKEbmGPcZoi34JAQ5b5bpBPz6kR9eoyu9+OdtFnB7XpTjemgLPR
	 cy88rTb2pLrJpnP2CUC/lrt5cCepD52jBH2zAUEzQgwc9Wr+Bof/JDKIisBNivacYcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427480;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=;
	b=ONDAPcVs66HFm2d3KuR4drXD2iBtakl/BuJMwMne7w+lmEuk6rw5b3kzHI60iGcZsZ8U
	 TPdHM7RmovkTP9GIpY9nlq15FYdDbnAB55NANmEiHSUijOuszvZI/s5dSWnJetJOqFJhJ
	 ViS3saAC9O77F7cLluWLVS/CR6FjjVO7UAS9SuZ+I+gCZbMAgk31h7iuyC3QjsmAjJXWz
	 A8W41tGLABLjdM2V1AtOYei6V3cGWPh232zjSKvOnPmCp8L5OF4mCRazI65eikrwFjZK/
	 oUFjccb2QTDR9sSTaEOKrK177e1nsdaXG9OMzrhODF0YhUlYhKCVPsVrdRU7g/Kc2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=itWHIf3K;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvVhnmvS;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B79606A32D
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 23:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B79606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=itWHIf3K;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pvVhnmvS
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id 7CDBE1300507
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 18:37:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 18:37:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796427478;
	 x=1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=
	itWHIf3KSf/KNNXoOSUZaATOEbyMlhn7hjDgK0dlGdlb09rt2Y4Jl/IMAKNrAj5X
	IQN0cH9tsacRJTz2lpdMRfikohMlhZVq7gE1U+epsafDgg0K1ZTfX3TLG+HV/V/I
	5umImN8ssnkwQP4na6lpZnE+2j11+BHGPAc5maz46DCC4yEm4rCCv5RNH8BTFQyy
	97PZbyaeBXdtJVCQJYtqKB53uhWdgUhqbjQY/No/YWyEUOFCOMnB0yZzhgLY7DiA
	b9XI04dwz++DZBsHjENEM+HOBJvsd2z84ek7mjp2+hDo9HK4ZlvG3oZhc6+nnm+r
	6Ahj8rKMZlGpb3XXOpS4eA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796427478; x=
	1796434678; bh=FKlSmXc3gJQRUZFCes3fgIzBkY3XFmv1bV0VGUoVqbM=; b=p
	vVhnmvSDM+MpTAMkZ6oo/ExgmZjxrGT02abu3BIueojsE/+BVRqMi7olRvf+ZRCe
	CDkgeBC24HksS9iudwqokVwqIwBCVfKw0euYf/XanJS2LC3M/GzXcslWFuQzf8c3
	M8oaDNH0UoO6hqsY7l1hn6PeXf/qTbcOk6Zf9g0l36kJiX9OmfmlmdNU+twDS4Fy
	bxGF3071AHN1dhVN7PLBhTKi1NLCK9n4ZgS1Fqi1W+L+466y731sRrcdUv3rn/l4
	Nwdf3BEkA+VOnWmRbWBZZruMu84djXXc/JZhAHQX8P3HPzYAqspeFT6woKR2iFQ3
	GWQaP3VfioEdgdBnPldAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796427478; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:A66UxHodk/Je0sDhcNDJoNyssAVo8em46iBGbKLhk66yiY7
	QLrCGhhfIemkRv/kK7urgKKhxqCPQ8p25WZXOTYUR7GAiL+/P31W4/KDGBMy3Toz
	v1wMo+rrKTt+Uy6jrarhZ0xmU8onFXV5YGEhTE0scWotkjLR5T06TcpEIqvaEoLO
	AkvSifHJgcJzCUR+ruYN7XIaz5yP/zN9Zt0EYUbk5AFvby0L93bbYwc4jHwZX5qh
	RfaoMU7WphPHpsLDGMb9cQZt+yx3QQR0Vx3y6WAnb32GHzGDyNtbQL3nu2HHeSAS
	uqphAabGLrLZ+PpUByfq5QM4AOLZ9E9MPEgjr8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:98YG/fG62j6HECiiAku0UZ7BBzE2KGrPPy5yUbCXFxM=:Mr+CintTRC7OkVNZVwU29XsB2S61VxhN7bd7fIH8m/I=;
X-ME-Sender: <xms:1k4Tayx5ZcuOwP1iyZCloYmqHRXeNXzrl4cRxDZAnUcq6L325hkz7w>
    <xme:1k4Ta4ceiJFX1QTYezuEJGzRP0U4NE7EkELHMwsZY9TlDg9wkSRCAlZbw_5abdce1
    CaaQxhTuajpnczHcAuiv-SoM3IHmrDIawzt0ysfuuwdnL7KDsE1oGnA>
X-ME-Received: <xmr:1k4Ta49nuAFxpGXwaMh0sXXrKbbhzPi91MOEWZ0hC_Jkcbfu9fNdinczTBRWYA>
X-ME-Proxy-Cause: dmFkZTFS2qnVtvFrbz2gEnYNW/9FdFahgXkakY4kU3y+ydv8jEsiOIkrwchPVeLIOVCQSj
    tYJSEwmoY+WSZnveAM9zJOezqvFYZp8Dlr/QUyRE72MbdMo6xqFyifh6PK3U0LggxUJtqd
    HRwk8cOHXcaXr1UFyAFovqgC7hNabVIQA27I6HjOJc3L/nI/Lm9cE8ajQrSph/CXDcrjE6
    7k8H8fKgzyVigSQsOGo3mxhXxhapyMHqT9LAR1HDa/zFinWKuCqKTN2JTI5x/KRj6hVtJw
    TZHkKVGVZfj0qr9Zl8NUJlp0pkmNYtbTX7Ht9MOqgqC93GVe+PQp/lqU35YeH6gLXvG9aK
    YRUmngdtcIX9swB/Iy3/2RKET7RJQIvAQZmu+aETWCKb/LKtHizZvYHg8nbYWQd4qIfZqg
    uAYw5KTj9pidiYC+jc6mC0JVAvX9lEXHNWxJ70afrLCLgMxUXTs0OBCUW4Y0eBcWfsZhZx
    fyMYTWN+HTfEGF0UrR27nN7li/XjhP0YamV6qfckDTwJBTNKjpwb+/bLXNoC0fv/OOOctS
    K/jA8j2liGgY6tc4XXouxY3ZX7baPGTdWhOqKYqxOFcYXmyYLHGOTPWc4NUKDvLo4LCnYH
    DHjAfzzQqKJg90zkQyt/1WZsgp/4XC0FQSkmjd1JpYUjuidusIZBDofRnByw
X-ME-Proxy: <xmx:1k4Ta5EawOfajchyvuJ8yZESqpkByaufJOEVqgRuisjN7FpYtMpZMw>
    <xmx:1k4Ta4TbjCFeUS6PuUHD_BMTLOZJUlSOYIx20A9fHU6d-H8kpf5QuA>
    <xmx:1k4Ta9AYwcOXbjcQ82nA5GOJym6wLnNhzAbb22dU6EMjoBWcyYvf_Q>
    <xmx:1k4Ta6jvSesD_1vS0WA1YdwC4lXunjDa_yR8UgSUpJALuwJFgz4EtA>
    <xmx:1k4Ta0VSZwOEUS2BwQu3EcCkaqlRlZ0Hs5Z4woY3idI5uqKr4QWraNKj>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:37:54 -0500 (EST)
Date: Fri, 4 Dec 2026 16:37:53 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Manish Honap"
 <mhonap@nvidia.com>, alex@shazbot.org
Subject: Re: [PATCH v5 2/2] vfio/nova-vgpu: add the Rust VFIO variant driver
Message-ID: <20261204163753.4b4a9df8@shazbot.org>
In-Reply-To: <DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
References: <20261204144900.286240-1-xinmengs@nvidia.com>
	<20261204144900.286240-3-xinmengs@nvidia.com>
	<20261204161200.59447621@shazbot.org>
	<DNCC79MFJ5XJ.1SSP2B0CI7AYK@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 05 Dec 2026 00:28:56 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Sat Dec 5, 2026 at 12:12 AM CET, Alex Williamson wrote:
> > Why do we require VFIO_PCI_CORE is builtin?  This is not really an
> > acceptable requirement.  
> 
> This requirement does not come from the driver, but from the VFIO Rust core
> code. It is an existing build system limitation that exists for all subsystems
> that have Rust code in the kernel.

Suggestions for where we can make a RUST_VFIO_PCI_ABSTRACTIONS Kconfig
that depends on VFIO_PCI_CORE=y, allowing NOVA_VGPU_VFIO_PCI to depend
on that and moving the requirement into Rust space?  Thanks,

Alex
