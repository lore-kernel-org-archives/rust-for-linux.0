Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298340;
	b=dZCShltLpNHr/2fxYLC1WliJA1FmF44FPvoGQuOATJqWMddfc77uWd1qDHVBc+On3NWp
	 X2YSWxEzzScg5mJe2QckRArv7MqU9P8YteeJlMm8PqRyXgqPdC4lWTUvtUQ4HofmKipIc
	 Yjsj/7iIRmGUpRCi6bevg2WFc9kFU0C2bf2QW4PIV+zjRicbfgs6PAILlEVlOaDUsYcok
	 6M08WlIWeVi5UV4la9gLoq5j/dNXzdhFvVbuDeAjiATiPb8S9WoIzviKvj6ET8E9PlHLj
	 TdLAl9fqxiChk4dozHx7NQlHTTYQBFuW7RSvG/BhWBq7+EHodwz/ETtGrk/0CHs6wSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
	b=vdidc7bc5YDgM2RAG54C2L+AtxW0cVHhF5493Wa/8zXc4pGqAxeS/BI7sLNRYEVFd1FS
	 noPqLvx6mjSG2sgkEvxYpQMAXJ8m1LIsJwJNorcWkyES6Hc4hnUDZSu5oQodGzc+x6yWD
	 ZJlGp9ejbuOzJEA0CwW2QVANjcOnvpEqxFFsFtGHEeRtMZCeAoQBLxgsuXccKN+gn0d2W
	 B7AXkptAi/pdaGvh4hAxwxVVABW7/W3ltwAm+rWAQevliD8jsM7PAANOzzOKiliKDDoY5
	 FL/whpYGhjSaD6YWyAi0uKk8R+7BjNk4fQIJj2CIKRlRODwK7QKaDS2YUruqOUDFThg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE37606A32F
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 11:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXLbInSZ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo593018f8f.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 03:45:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796298338; cv=none;
        d=google.com; s=arc-20260327;
        b=oEs5t4iKBfBaptnIYVwcyYrvtSJBTQ628tFy9Xt6Bi6fgHTMjPas4aMLItRP7z9cmp
         mJhV8AyUN/GEe/EMCj5eQrfJ0H85osLRi/lzHigepfPEk/gYjmFii9F640BmJjNTglaz
         lFyaRfvDj5QwTg/FvpGcORp95eC6XN0+NEsLe6IgVY0TKGyWAxsuk4LMw0Xbl3w4kXP0
         e53FtiM5/urF0NHCipGSEtig8NJBCUCrBkaFQRm1ZsTAc3twBgCfLkKvf8EXVnXkt1+v
         VMwptiHTgVlo4Q71hFC9/3xjsu3LRzIx0Ic1+H7shsrkm9VwQw918e+BWT/I5IVU+DKH
         mqhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        fh=OxN4TYQlhxhmao537H93oyDHtc5oldq4gUr/DoYRih0=;
        b=A2oJEThYfWJDJW/XEdX3s6kacwYrsCDKfc5FaHIg7Bz6TzmiGGMWhNkiPSryASdE/V
         zoN05bW44iBy10JOB14pUp/0H/jTAeCZ32fzQqKF1D+cjjqJ8qTfEsI/jrWyywK0mWJA
         c82UwerfPMXTvDE+dqHiZmBi2nPIbWCG1vwolsZFTO/f+Ns0jwR3nKGciRKGAW/C+LW5
         A2iPQ3i/0mtRlJvXxmdTMGqV8hgptDanxdQb5S63uXuszqzNBkiasTh0teIfKqVFCe8E
         g2qYua7rTj2SGybSjeNXGD6/OI1Ng8ug5l1HRCD8anDGzYcWThRF/+tGfPzAdarnVfw5
         uHhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298338; x=1796903138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=RXLbInSZ5g0crI1oR55Bi0asJGIWFrdCmVOPr7Zp76TJkSYuSv8Ep3z6f+8WvbhXrA
         Hxb4Oqts4eXYFOxYbBhChbJRVHzJW0mJLAXmq/JUCJD5u92ymrr5pU0ZJ5LDbqXaiCvX
         faID/joI9rFcjazojntSVA32AXSD1OAndTn67SA0Dredz6dSukqPSjJgSn+oK925R4kf
         KKki0dkkM6KoVRT/zuKjzYDK3X57pbNeYy6PQAv28AbVY7sdul8AodFSEM/+ti0GBNwe
         6fdM8Z/7pn7xBWNAQp5+HtiU644oxrbFrRSz6CR+z9mJplFTOUE4lfoK6wLASy+d3gg3
         PCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298338; x=1796903138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJrKBLJVBZEdl2Ni62HY76o7dFdG6TItfEIOhHIkwxw=;
        b=wfWPYCVvZ2zRfzmn85T0xdlolrKu/gZTURWuZ59HcahRrr5eoqY0UJm1uD50IUrSKU
         yjPT3V0BKk2bAUSpH7H4rPtaNE9wBhmD9uOCaarj8JXexVgm1uwa8hSw4ZcE3nHfTw49
         UouSKNyrCKh66/lhHSbMWuKgP+HHHoMpERhVUBhnVdLqtCc1mX6K8vtgDSlP6DXzn3Dk
         vd/hwpBswsfAbUBQ4FWk5T0SOQg+eKe3yoMVbt2rKHX+bUq7KQyeGDexLGvH8QouB8Br
         32kZBU7HtNj3fYe3baXZexI3DPMN4xdXtKPGVM+qjtoSISpWr+W8hV3t1TPBGCJizYip
         oUmA==
X-Forwarded-Encrypted: i=1; AL+hErGksBy8HYvvGuu8NtNhdbycgwYHd/W+68pwyStb8Es2BuJ2ACkNNen3pAcx8V4gBrRZfwh6Iq1b2ib0Js31Ow==@vger.kernel.org
X-Gm-Message-State: APuU4Z+sDO9j1KKfJmY3goxyeou7GaeBDivrz6gFRI1pTi78Yjg601PP
	OJIzbKKzAm8PpENYEuwpXHB7f9lzt/dSIBfplDjLoBAN4BM8YrrnOdQ5AqfruGrCBt90xbNuvSw
	iOeguTNoS7+qMBWNWoLb5/EJWRkU0P/V9ylSJrSXm
X-Gm-Gg: AZFdTZc+ilp7jqYzGLEj2Ca7YqFiX+2gj8YW5cKRImy12J9fpwu2rrmWPqehjOsmn3P
	8kk50m+cmjpgX3p0FquqWBw3lrnjJz26jfnjB/+yQUSQgNvmsKbB5Xy+jopFrjHuyKEouApPPGz
	a6rcbV6/DqqILlanLeuHIy4ntIYZ/LYruc6JO+OfQa5qbxfp8X00C+QRkJ6LQyldKJgCBMT0u3E
	DlAbHq4FD4aX3aKgj3fQfVTRVsNJgDKzZvNyWdlTm6vJkwfKUZISH58DeO0/LNXSRAjPiUNcqqx
	WZtbqOIvPrkxs27ENPne2Jv/vasqAqCSebICvfl0yZWzMvjLNv+JO44rWDz0f22NShwTM45QFy+
	u93vqiXm3p7jaRY/pretmu6x9yxEX8ft/I7NtowXmuLSDiYxHOcpyfRgoJlN94gkntxVQ48EKjb
	olr9Q2BlmcfTLs98VfwaFGwdwyjIxN+n4F9A==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id
 ffacd0b85a97d-4cffdcd6b0amr2681184f8f.31.1796298336304; Thu, 03 Dec 2026
 03:45:36 -0800 (PST)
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
 <CAH5fLggdaY3dYi3z4N6Woc3sY8f7AuL-BDVag-UqB4d2=OOgfA@mail.gmail.com> <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
In-Reply-To: <cad27a77f8da623920842a4f26e5332b721f71d9.camel@mailbox.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 12:45:24 +0100
X-Gm-Features: Aa3M54rtbwyS3e8mmb9W4tE_zOjB44j1Xx7GgqhfCLlVhoPG2IUun3UV_pcW6ro
Message-ID: <CAH5fLggbfw3xGePN83D=RRsASg341ob5RFhm6adpsK=fcdnqww@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 12:14=E2=80=AFPM Philipp Stanner <phasta@mailbox.org=
> wrote:
>
> On Thu, 2026-12-03 at 11:41 +0100, Alice Ryhl wrote:
> > On Thu, Dec 3, 2026 at 11:26=E2=80=AFAM Philipp Stanner <phasta@mailbox=
.org> wrote:
> > > In C we spent years explaining to people that the compiler should
> > > decide what to inline, with only some exceptions. Yet for Rust we sha=
ll
> > > decide ourselves. Why?
> >
> > We make exactly the same decisions in C when we decide whether to
> > declare a function as 'static inline' in a header file, or as a normal
> > function.
>
> Then why can't I decide that foo(), despite only consisting of three
> lines, is a slow path, unimportant, can have its own symbol and does
> not have to be inlined?

Generally, the justification for adding #[inline] to Rust functions is
because the Rust function does pretty much nothing else other than
call a C function, so you might as well call the C function directly,
if there's no additional meaningful logic in the Rust wrapper. If the
Rust function does have real logic, it's a different story.

Alice
