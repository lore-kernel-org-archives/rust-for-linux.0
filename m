Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294483;
	b=rE1AGtUdbpi+Ce2Gncx4+690YBpuE+/Eis5m1KY3+M+M2uddef8DuTDAthYLvxx61l1S
	 +dLUsmcWMnBZvwKyll1pf2KFdeuBcRwR0wROVHXBtyOYQBh17Jxduv36rA8uhNmTnFaWc
	 P5bQbJCVsyeyrsQDPF670RhX+AU4Htn9s6LBF6hu+yL/vEYtzVduDBVJDLTs24Bo1dLOK
	 l2bnGzwGVUth5vHLrKA0i6iWHFeWUTRWwuE7I1dZBFEGyMNXxOCSWoOPpYDcSphOOXxGS
	 9SodiQQvgYCPJldYdQgB8yncqipwuy7sX8gO1M7Fq1HyrYi+m9LOubuFlmeeDugFMnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
	b=vPYvnfYZ35+AfVg7PDgxNH/1W77V1MvJFN7KEybfVGZHRp2TxBUN3qCxx2LFavF1B2+c
	 fQEQiJjaY11snpKPUYubmQJJDYeX7uTbu1mKcHrAvKVCIqajQhUSBp6LR40vSZTHCGDC/
	 iR127YIlKkzfei/WH7lE8ZSp/Drw/TvjLXjmWc3Y0TdLfqDr4cFhQMMCzj99o1zgRWYQO
	 lKA2+Xf8JmnxOb3b9x0mn8kPy52FRcz5HD4J69EelMjPCSOcV1WePgOcPvEHJ28yD6sWB
	 flH1rHXaXU/ccjBv3VPus99m7mvc+YvrA4MKdTAugI5BnxVrIqXY3wdg7QRksXMA0Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2A4606A32D
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mibFhk9y
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10761510f8f.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294482; cv=none;
        d=google.com; s=arc-20260327;
        b=IcEdZGpikfxMnERu3KUaooMz6Inqpr7DNzjDHtdvQ3oGivZHnZYagyO2SiS/M47ZSb
         dXRV27z9M+G0TY2PJa4ufJ3OQhJjkgL0lYtbyKfODPBMfDR04hrVY/ckdpjm8GUCzapA
         a6clfN0AfjkoldKS94n2fun879kuzFBI/53XKxeqmH3K/uFEjEVteO7v8cD5AP6Jbhp+
         EcFlC7ZpeVd+1HGXVz3GPquloeW9QvNvJl2yMGMez6X7QBP8lmpWSe1BaITVe8SGFl3G
         Nm3/FMx8jVqA3U7KCSTfbuuTnd8U9r7KBRCeNV+Cm3hU2/0s/8JBmO8tHUAPoSIwv5Nw
         e5cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        fh=2Ojcay9Sc+chxTkwEVOgN22551sUrrYrohIo4NTp7ww=;
        b=F0bc0lQoMLDfl4hpI+cr3L2tCeipZ+9Z3VXRoZXRecAjcesOdUsBsf6pMbkSbGnoiq
         1NJybHGlzZc2xmZFATMDLu0d0nkjGF2J/qbg93edqp1JesxQu/G47P+kcaYnPABKZnam
         t7++Vd8psjIOjck5Sr00BqYi55v2Vux3YTf47i7wfvQ4Cc2XJ5rF01wak0uuhStx//55
         DToyek5kYc3P1zPUwoCxHe/BqbRVpWHbLKWautR7pa2P3Y0/3/ROW6ZLQf0FbkHg2TO/
         J323OV9IP7PZas9PtKELFtiREQyoFmUMPBEKvvGx+dB6L11tRU7pJH1x7peaEMKednGi
         ocLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294482; x=1796899282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=mibFhk9y+IwoWl/yk9lNBGu5AezpNxS0kx3rL6zzyFh0MU7xg7oU7Zsxpg6DXW55Sm
         G/7yKO14NaJKQGGKP9G1yHWbPCZnXI9FJj1xlidGHWRREYisE6QYFE6bM4bhB49Jv966
         pZUPuOckoqzw4er5Z6TjOh83WjCVF2reShRNGZfvhJM+ALVX00BSfCB2crhQ4Kq/wDTO
         l24nyqF0vq09x35IskEBmJibw8B0fXGF/9jG8eyiXvkYi+lragrI5GHCw6CkXREWryHn
         kL2PnMmtk/5TR4zwak4XAvp2jCZViHFZZL+NvtgV87R2Z2HZuop99M+U1ocWO/SIvaoG
         kg5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294482; x=1796899282;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsHc2HG9+ow9MHD0ZqzIMkTs2dhvfegWbdoErc/xVpc=;
        b=2TVoAqTUUlN4oRMR2V45WHmlg/76etCV8HeOvUBqIAlwMndGyM3XVfbRPTAoS4x4r4
         lzW/17US0bDmxwdGkWq8/yOhRpErbT6xyNakbr0DQlMAP3P9aMmbwOo4asfhLmvjn7GD
         wFAYN+v8FTDeRGfrLIM3VWdv2KwcvyC8uYq1/yWXpFpLvhzY35XncWzRncyDsPswWhoQ
         zSzZQ3BnDDWaZLRLVHLWCigXDDFRThSxDzCQpdSNYovPe44kmyTyZ0okcZQF8eDA+C38
         InpBPZjrO6ORVAgN1p4+EppXQR4dTjDGeJw91Wny+pRJDUgW1fin6P0vpqpizmxsgT/i
         TO6w==
X-Forwarded-Encrypted: i=1; AL+hErFBzKlQK95qAJVYyHn4hPWzd4pl38gmQBL1q/isKDCubLGKX6IPp9vryhbAmEwsk3hvzpBwyYp7kwxf93VZig==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zb3vTMw2AtEtd8fh+Uou7mDDWERO2/V1UV5cCeIUET2d6nqH5
	uuORKxyJqVWk/PyjW1R3D20BrxM33OgQ9RBDsXJ9J10dVEWLwaZskOp9J1IE6FomMG+VkBBOOst
	haGhlTTbrKcx9lnejnd5p3S8xyecwQOf1/4UBJrYr
X-Gm-Gg: AZFdTZdnDu16gnUF/FH11BWocMsF938IDbvUcVN4Qa1x7arr16wqBQvHZsrgwGfysUP
	3ZbwE6awQaQ4BhiK5jSDFv5mlQm2SHq8lfZi98fXCl+Fo58LFDFr5wPEAzEiZ4Px5A+SGQ6bc8K
	A0myDfUJXOpjwEeoRVuYR4G3yK0A3eNWDu4Ch6iFXGyFAT6XhYKgcHRVwJNADzR60e45WdAbjbM
	inmRukhgOUK7LSv2e1ZMpcwolsXT2LALAPfxrZ8JYXrYz6Cd6E1w3UpeuJ1kdr7kXo8ju1O6Dzx
	FULyouYlZXNwXb2/FaW9CXqWrMY96lQ98uLAvVoccPS+KQcwDjWMnfYZS7muT7QDY6UYu63LPYh
	eMAmLq5ZxGKzBb07uSLJWVjhISYpCpSYWNZ73RPqXuk6pHfASvrHejqIRhxp01AvEcA8QZFQo7A
	bEY5rWsWqacMsd
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr926554915e9.2.1796294481033; Thu, 03 Dec 2026
 02:41:21 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202113914.1660411-2-phasta@kernel.org> <20261202113914.1660411-3-phasta@kernel.org>
 <DNAETMXKVD6W.235BUDGLHC8QH@garyguo.net> <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
In-Reply-To: <0475e49c9ef2c122f784f2fd449eb48e731ba1ee.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:06 +0100
X-Gm-Features: Aa3M54pj3syk9rt4KVw4urPlL9sVDLovY2QfvTpLAqc_dAhfiJKYwI68X9JjUZ8
Message-ID: <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com>
Subject: Re: [PATCH v3 1/9] rust: rcu: Add RcuState
To: phasta@kernel.org
Cc: Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Matthew Brost <matthew.brost@intel.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	"Joel Fernandes (NVIDIA)" <joel@joelfernandes.org>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Yuvan Shen <yuvi.shen@outlook.com>, rust-for-linux@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Wed, 2026-12-02 at 17:06 +0000, Gary Guo wrote:
> > On Wed Dec 2, 2026 at 11:39 AM GMT, Philipp Stanner wrote:
> > > Currently, Rust's RCU abstractions only provide a full
> > > synchronize_rcu(). Many users, however, only want to wait for one gra=
ce
> > > period if a specific grace period has not already passed.
> > >
> > > Add RcuState, an object identifying a grace period, and implement a
> > > method to conditionally synchronize for that grace period.
> > >
> > > Signed-off-by: Philipp Stanner <phasta@kernel.org>
> > > Suggested-by: Gary Guo <gary@garyguo.net>
> >
> > Please ensure `#[inline]` is added as Sashiko points out.
> >
> > Acked-by: Gary Guo <gary@garyguo.net>
>
> Thx for the Ack
>
> in this case inline is kind of non-controversial, but I still don't get
> what the inline-rules are for Rust.
>
> Sashiko-bro for example also wants this to be inline, which does not
> seem reasonable to me for status():
>
>
>     unsafe fn __status(&self) -> Result {
>         // SAFETY: Safe by the function's safety requirements.
>         let res =3D unsafe { (*self.as_raw()).error };
>
>         to_result(res)
>     }
>
>     /// Query a fence's status at the moment of the function call.
>     ///
>     /// If it is signaled, return the fence's result, i.e., determine if =
it was
>     /// signaled with an error.
>     pub fn status(&self) -> Poll<Result> {
>         // SAFETY: `self` is valid.
>         if unsafe { bindings::dma_fence_is_signaled(self.as_raw()) } {
>             // SAFETY: The fence is signaled. The C backend ensures order=
ing.
>             let status =3D unsafe { self.__status() };
>
>             return Poll::Ready(status);
>         }
>
>         Poll::Pending
>     }
>
> In C we spent years explaining to people that the compiler should
> decide what to inline, with only some exceptions. Yet for Rust we shall
> decide ourselves. Why?

We make exactly the same decisions in C when we decide whether to
declare a function as 'static inline' in a header file, or as a normal
function.

Alice
