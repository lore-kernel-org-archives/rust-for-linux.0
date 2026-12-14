Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265654;
	b=K5skl/2Pg8exbCY8BRV/Z/yDA0e7ml3bYLvQkTx9ikgnPynAQ8Awtc3zLQT4MtkL4Heg
	 9E/vL6IS47ddyJlUWwXM7Ywfdbca+p8ycEl6pJFv8xBTPPerVK3s9S2ip2u1VCAfmPXTe
	 4bnN+qG7y/g5bnE0orC4tuYcBpZIQ1/Atm3UDIYB5ofcllHdlMGqwevA09ceRvyrxZa1x
	 xuEfHjf1sMoPsA0ebQKO+F+2MHCQy2Dy0byoB6Hshj0rliWIyC5Xg2W+UOrJw50zPZZcn
	 w5FfKAsFOIN/NWjxO/qvMQdsetc4WcBPCV/OuZ7+M6vUSPTUWbxFwVP8uGaM+Xzy2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265654;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+ZouWjJFkI/Km/eXOlhQ+RYhZdZ2DIT5iblAYEWsJ4M=;
	b=xoiG4hyfF1VfCfWXHgnGO9aHyAgMSAIDIcXIA2tzKbHx/4XQ3hePsRuG2IeAprWW3XFE
	 bgqT2z2oG7X/OUvoOsV1N/IvaXKcDXVwRoT/fuWYDszsEdf4zq1VUoXUmxdtZK8/4BGeF
	 YZKUcHxq0UJnvpAizgIB6ZPO2FuNmUL+USQp3JxDsyig1wqmqhbg+HtGTBD30VcPlE9eg
	 tYrfWFNv0NkZc/J/gQhwM+L+N4ovyk3Z4DD0t539498zQngw6sjXHXAKji9r9xQ04DpTL
	 aFisVa0x9oKJ6hh3QWRPgmWFPaXwaCbVFupwVng+zDecpLGCBV/jILVuxNEy4QU+hdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIPVRc+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1018B606A33B
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 16:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIPVRc+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB1E1F01567;
	Mon, 14 Dec 2026 16:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265653;
	bh=+ZouWjJFkI/Km/eXOlhQ+RYhZdZ2DIT5iblAYEWsJ4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mIPVRc+i9XDUU0+jSbx+ALHcjgyFIIqRwDtBfeLVXv9pO64bsmES2n79ijNMQrEV+
	 fsSvC+fPBZtiiXksZtrgMM7MTU7eoQAeCo0ZuPCG8Y51E4z8wxfl77bAp4HjHoPJcO
	 QJY2H7WWqIpZ4FZYQ+L37tmuOEryqRvj4ddxaUCF2mE5lmi87SJSCjwifbXpVn3L88
	 xCE6dAuxX9Bkd5TD0fNP5uLO8Q5agVVMl9UKf+IbH/0icfJbydC/Ky8q4qU2mc8/Ds
	 ErXRO2laV6Gm0TVIH56h7feMEuPiJr2AEjzdw2HrJ4MMKiTCgGFJ7g+pieCSBtdt35
	 DKPNbVGb45Dug==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.phl.internal (Postfix) with ESMTP id 8DF7DF40066;
	Mon, 14 Dec 2026 11:27:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 11:27:32 -0500
X-ME-Sender: <xms:9BggaytPQkFtkUvnFWD2wIbXalRipN_LwRlW_F9ACAOCsaSIZi0UtQ>
    <xme:9Bgga8qegNK0ByKN4IEnu4cvFQdnMj1Yf8elIFkRD_GEXocDb24BWG_egLK5CIsdg
    -DBmv5jIh_SSg3gRaABR2F16tfi5Tt0a7vJbXLqwUu0SgSwjR7W>
X-ME-Received: <xmr:9BggaxKgD91b07ja-zn88uR0-CViyzA7kENfN9V5M9Q2U7dqB1LRkFttVlKe9VBqw5SWeSGIU7PVLRW0YeF5ZDuH4vgjMyWs>
X-ME-Proxy-Cause: dmFkZTGR6h/Qm4BK2pRrhO6HxLUxUZqPevct1v8ZD5tQz+DLtVkelNvLCnjFo9IsYb6TuL
    v2cUjK/nxm79pRissM/JW0JyLrPDVSatA7UykOtq/Xv/83nyv69QAshEdAorXcjyDu3Jbm
    rmUvm4TPpkgPTE0fjUCph24Bnk/A/lJMrrhqFyEJSgCCdHZDlojEcvkyN0WDA5eBv0r0QQ
    V8LQF6TaD5W8zPiZdmqjNXH3p/aPkMGwUvonYw7eQM9GP3aHT8Jw0NbXP0fihmMDQVms6E
    XAtveRVYSeNU1IPK3+TV2TIXMx5DBu9TOxloUoEXQqNS3pY4koBHNI+bcWBENEPIMQ9mI3
    p067fFqQ7iv4/YAwbNRGygaiQrsAzzp41u2pYxv+Q6eGEArSnJoFQfh9HNY2yKrSi6w49s
    C+Qgosy+wqdF8xa6Wgt1c+SY91nfk8edTHFpr4v2sKUT3p023m1q4DXPm164OgpqwKISNg
    arGr1k+GsX+65ZBZWR2Q4JU4HlCUpK/Qz/l6Wcv1CFxwPjbnAJ9l0n6v1YQctGBrLQ8MBp
    AdnvSAtoGSPjctLZ1h7+ScEaaRvZ0t3psEthDkvQLpWDVgrvb/5IWrdYLuW0H4JkgiZqyo
    RvgOne1totxa+fWKIRyjixEOh4Hx0FKZMlG++wc0rbQGryWwChOCUqqCyhNw
X-ME-Proxy: <xmx:9Bgga8uSLfQ1frLWjS3d8fiCq05WpQBdKPBGQc0AlT5u65eEO-UfUg>
    <xmx:9Bgga-B16Sj5IvsIpsY9-FjH8Xw4z8g2195L4LgtnuJ4c7U-bcOfSw>
    <xmx:9Bgga07wrlYB6cCmicxUlMYx42ErFnOB0bPteCciY-nN4Qa7GkzMHA>
    <xmx:9Bgga2D2BYMbeBXRXyfUpOEKj3DBWIlGmOYExQROHHFNvDWsnBEpkQ>
    <xmx:9Bgga647mQzZLS3OT_-x2_RjAsekJQ-hqYFdMl1L8kl2ot8EuprGRyGy>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 11:27:32 -0500 (EST)
Date: Mon, 14 Dec 2026 08:27:31 -0800
From: Boqun Feng <boqun@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@kernel.org>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>, Gary Guo <gary@garyguo.net>,
	Alice Ryhl <aliceryhl@google.com>, Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [GIT PULL] [PATCH 0/3] Rust synchronization changes for v7.5
Message-ID: <ayAY8zfGu4rcSRyg@tardis.local>
References: <20261209163059.79810-1-boqun@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209163059.79810-1-boqun@kernel.org>

On Wed, Dec 09, 2026 at 08:30:56AM -0800, Boqun Feng wrote:
> Hi Peter,
> 
> Please pull the Rust synchronization changes for v7.5 into tip.
> 

Ping! :)

Regards,
Boqun

> The following changes since commit 366f9b2ba4bc7087c302c50b39f994962b759ccb:
> 
>   locking/rwsem: Don't let readers retain the lock past a queued writer (2026-12-08 15:26:19 +0100)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/boqun/linux.git tags/rust-sync-7.5
> 
> for you to fetch changes up to 1e050a2339f610f3dba0533119cf2207d0a868f2:
> 
>   rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync (2026-12-08 13:49:31 -0800)
> 
> ----------------------------------------------------------------
> Rust synchronization changes for v7.5
> 
> * Make `GlobalLockedBy::as_ref` unavailable if T is not Sync.
> 
> * Use the new NMI_BITS definition in selftests/bpf.
> 
> * Export lock::do_unlocked() as a public API.
> 
> ----------------------------------------------------------------
> 
> Regards,
> Boqun
> 
> Andreas Hindborg (1):
>       rust: sync: Export lock::do_unlocked()
> 
> Boqun Feng (1):
>       selftests/bpf: Use the new NMI_BITS definition
> 
> Priya Bala Govindasamy (1):
>       rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync
> 
>  rust/kernel/sync/lock.rs                       | 26 +++++++++++++++++++++++++-
>  rust/kernel/sync/lock/global.rs                |  5 ++++-
>  tools/testing/selftests/bpf/bpf_experimental.h |  7 ++++++-
>  3 files changed, 35 insertions(+), 3 deletions(-)
> 
> Andreas Hindborg (1):
>   rust: sync: Export lock::do_unlocked()
> 
> Boqun Feng (1):
>   selftests/bpf: Use the new NMI_BITS definition
> 
> Priya Bala Govindasamy (1):
>   rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync
> 
>  rust/kernel/sync/lock.rs                      | 26 ++++++++++++++++++-
>  rust/kernel/sync/lock/global.rs               |  5 +++-
>  .../testing/selftests/bpf/bpf_experimental.h  |  7 ++++-
>  3 files changed, 35 insertions(+), 3 deletions(-)
> 
> -- 
> 2.54.0 (Apple Git-157)
> 
