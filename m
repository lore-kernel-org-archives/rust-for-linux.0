Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840343;
	b=k7FTklXs/AyLgabeHL9yGtsxJwPk5HJ9v0DmTVfK5GvMx5x2RMhlB9gwG+C8r2LXeKlS
	 fYUMq36ygQreuNVoMu0z2v6RQH8MHMM45iVDdVlc7dEW8WUBh/9Bw+EeUGfYR6GziSJHd
	 adP1OcfuL2kMnHtO1pEIidTDUa852N3DsUH5YnB07g8xgSAM3oQuIk11J+Br3kKvGIl2D
	 jD5xrbOP0U+2rwnaz1q5AuezfMKOKZPlOD+TwvJ1vfZy7DStMebdXFySoPAxBTgiqbwJI
	 W+XOn3dcxC6iWLPSMFxJCvZIwtprva7A1g3Nb+88L0r9Sn+LrDq5WFtWYudrItMAlMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aWZMjsz2FDs9jegOWKCc4n2Lut/IeYglUp80bNw3X6w=;
	b=EBhHeXiv9b0GKGhX6zeMj6l9ecARqzF9dKHof31swWGP03W105yICCjnSCDcSN23isLQ
	 8mBeZFUP/3NNXRn/yM+vH93AAqtoojdS/IMwpBt38hHlOpdnZ34UkN7pzJ1TkaJZ3K855
	 ZI9ZZjAbvWt8ce/5PmoRh7F20TwJI1uQgj1umHBtciZ7ZoYUTFPNi7Veb0nCPwUJzB/Bb
	 GWdzj4URwwlb4Rrec7alBuWvqnblVyJ+f84/i1Uzu69O8ergIf6QxX1q2XL3TByF36XpY
	 c/IhW07yXbbiA1F2ar3O84jHyTGeM/EDIZC8oPPbDkiCNZwwNsi9M0aLe4v0Fw8uSvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rloyLTvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB86606A31A
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 18:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rloyLTvE
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so1628171fa.3
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 10:19:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840342; cv=none;
        d=google.com; s=arc-20260327;
        b=JdpQpnQ9bDWMeDx9zS2v4yS/grlEIGgFyjtRIz/qOVKRWEXl/NW+q1gehc/oWWp6cg
         WREHWnKxF7tkyTlMg77VIX4wzOyveiWhNFyuIZ6ZXE/jYm+S5ODDmDbJTqKTH4uDNfyY
         r/gkMpT1+238JTyNntBiyIxMDsw2DCNXaNZgNirHp2LE7hyP2sTaukyJegQiCMvGFCa0
         oFB2DTCxlkQRgarQFNBLSel2fzJr87Lf+yqn8aWY2d/uwyU3IXpiQnR0Lqw1CW5Iq2KQ
         aewDXiT7s0GRqfRIqjiRneoi6zmNjwtJFB72ZgapEDBRDTcN2HZQyRmCtB1QcgVGHSqu
         YAcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aWZMjsz2FDs9jegOWKCc4n2Lut/IeYglUp80bNw3X6w=;
        fh=M1dwsJbjcMA29n4yvLdnuWZ/y8RQjaHe/CqdXpytR48=;
        b=n9xI/f1Z1H4P/kg2aC+UGKIlCKsnRlZGFnEF81rmIrSRs9lzV7SZ0xyh1kd7WY3mNl
         dKEEF5oqxLUcIOw1ASvyMfScC+2hyTGoB0v2jNLEVWa46h0SSp1XC3Ola31DP30w5Zbd
         1uQr5x6tB6+GsxSAignp2CA2vUP30Ieri22nmI9U21xtl2Es2KSG3UqUT+04/fa15W6X
         O3yectBvmxZb60bVgseV8cx+Xq4uEXvyLsr0996R8HAZxQWClFDVuS+D99LKv+tHTYHI
         G+HzM8/cpGw0PkG4Pq5LGP7mavdrMtLkvF7LRn4ZAR1Mrp1GwMsRzcP+aZNRanXFMBeP
         HXSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840342; x=1797445142; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aWZMjsz2FDs9jegOWKCc4n2Lut/IeYglUp80bNw3X6w=;
        b=rloyLTvEPCuvO3++6CxYmytZ2QcXqO0GvrjCIR2uqysb3AAgrvNd+Nbz2M4A/8QCOo
         UJFJjEzsXtk4KfwckoYKzx5bnN0Ha52Cu0hbcNe/HfGwaM2yJbGwrWPthmGbnn3b1BZm
         E8A95u9DJBz6yWIpKkRg5mTNAaLDGiYUefZ3YeVYne6titU9ph1ZdzPPn3IlV3W4P8zg
         ajtV1wCbVdESwTDSf1J8gmBPuNzLGduU0cKyWrxUavsFGMtuSafNtMS8Zh4cbdCfXnrk
         c/LNDWNFSX/LiB4zODRAOh/0I0PHKLgHkXTgo/5l63w7wZpvY22gdRTmjKfcz9Y+WOcf
         +MPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840342; x=1797445142;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aWZMjsz2FDs9jegOWKCc4n2Lut/IeYglUp80bNw3X6w=;
        b=Hi4k2xM+WX6a+hHL9HcjU9rHi1Ct1QkX+CyuLr57euw/eWMRlTtdEcIaIbsTAnxWPa
         Ck3H5uxL2xeRqti4DszuV7xLsEKltWKs9j+Wsxn4UtHoGJYuJ3iwaZznwqnnivri5M+K
         XO8yyqOYj0QGPsHxRqBj7OVLGnRupJSOMa1yc8pbwVd/V97vexpJ1AFcbc4N4OS0SHhh
         eVOMDo6KCZ1hFsIHu3O90pThWvYAWHZMHl82IjLanYcC6JKMORcZuFT3fFaaErn3d3tJ
         W5ArqYe0U7klvzmj2sMJeEpTpPQPXqIO6ycxZCfPsCrSPsRzT5xILjUjzcc03nJnx2QH
         oBww==
X-Forwarded-Encrypted: i=1; AL+hErHNid7FcHX/gJnBlCSS1OS2Tg6dga5rVrB62gV2UKcEkSw68DZhF+pgpEorLuuVty5hakw9B/3pCdqPDb0A6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFg5r8cpirMf54sDa9CPlvJVRLdqCQb8+pZZnL19ET5YPM97nGa
	MfburtNrbFCtPIcE+CvT2hn0EBUhtHvUCybwMLlXUlIFTS+Xj1aFhInUL21blKcBaGYmoxol+RN
	zvncPvgiyqMusE/wRMRwlmRXZ7SLnxHk=
X-Gm-Gg: AZFdTZdKSUm5D06Vd/zB97nXvbRnDELWxXJer2DWU0eNAVR6Dt741NjSchVq5hkGmIz
	dchmfDjbPKer3tJF74CltVgGEdpluf7HGhOuqcsqacsir82Ecy+HHGJzfrWwjxTgzWePW48mlBn
	Zxf4AErb0hnVDeqawYIVa9uuQSk3zM4XNAo2GeXiCOjV2PKnuVMX1R0q1chvMOMChCKiLf8Gj+R
	BLVIayvWNRn/HVAENWpUK6DP86ECcDnR6WngS4wE/tEhJIfWYKmUGtreP7oEx0E6KY2UjI7bS/y
	euPjEih2y+fk0AEQ8POp+XuA7occmexhFIzPwcQUVN2ShTqy+B+NqH6wtcYn0pZ81te8HmG7ErY
	ArKvCqyX6T3t2aTsbCt2P6P4t/qJ8qd4hcAxn8DjGSeJhNEBhyaVNDqhvUMdawR/BdxJRr4tOyD
	tsT66dyfgDkUBb6irC3pdJFFcYCDfMHECrUIJ6C3RICVFcYqu1/LTCcdYI7goLnhd5ENsfDqh3t
	NzBoFukKbn0JAxDK/wVMhzJcO+c7PFovGXHmysfdfqnbG8u6kafjczkH0eEiZXegVIoJHay
X-Received: by 2002:a05:6512:4285:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c3b84aea13mr596083e87.1.1796840341410; Wed, 09 Dec 2026
 10:19:01 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104231007.1240323-1-tomo@flapping.org> <20261209111957.15731-1-ojeda@kernel.org>
 <DNG9OMCFOBKC.1FQKCM18H2WTF@garyguo.net> <CANiq72=2VXwTC0SvkLP+fifBS5BgBU3TrVguLfw9EeMWqLJcSA@mail.gmail.com>
 <DNGDCNNDMZ3A.20SDCS5R4K52J@garyguo.net>
In-Reply-To: <DNGDCNNDMZ3A.20SDCS5R4K52J@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 9 Dec 2026 19:18:49 +0100
X-Gm-Features: Aa3M54p493tZaS1rdGHXN32mzobVQ5TR-qbfytfb4WJ2Dr3k6lYe_j6wO_KsvqI
Message-ID: <CANiq72nGq0k+SVfdCQ4eLMELxV=pA96nHY-GeV79Mzx0qQtU2g@mail.gmail.com>
Subject: Re: [PATCH v5] rust: compiler_builtins: Fix silent trap in prohibited intrinsics
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, tomo@flapping.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	fujita.tomonori@gmail.com, jpoimboe@kernel.org, lossin@kernel.org, 
	rust-for-linux@vger.kernel.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:13=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I don't think we should. As the doc is for APIs and not implementation de=
tails.
>
> I wanted to get rid of pin-init-internal too, although it's trickier than=
 I
> expected due to how rustdoc resolves re-exports. For `compiler_builtins` =
and
> `core_intrinsics` they're not referenced by anything so I think we can ea=
sily
> get rid of them.

In that case, if we want to have hidden crates (however we achieve
it), then let's have a separate patch that removes them (which also
allows us to discuss how).

Personally speaking, I agree one shouldn't have implementation details
in user docs (in general at least), and in fact we should consider
converting those details to `//` or at least an "implementation"
section or similar, regardless of what we do here. For instance, I
agree the weakening paragraph is an implementation detail.

Regarding hiding the crates entirely, one could argue that documenting
the crate exists may have some value (e.g. someone seeing it in the
build log may wonder and go there to check; and the explanation that
it is internal and why can be seen as documentation itself). But,
yeah, hiding private items is what we normally do, so this argument
doesn't have a lot of weight.

But there are other aspects too, like the question of rendering with
the public/private toggle I proposed upstream, which would mean we do
need them known to `rustdoc` anyway.

So keeping them known to `rustdoc` has some upsides (the lints, the
re-exports issue you mention, the toggle...) and is probably the
cleanest longer term.

Put another way, I think the hiding behavior should be separate from
the "give it to `rustdoc`", just like we use `doc(hidden)` to hide
items instead of actually removing them from the tool. In fact, it
would be nice to have an attribute that does that for the actual
crate, not just the items it contains. I guess we could hack it around
with a CSS hack to some degree, e.g. at least to not show it in the
menu bar... :)

Cheers,
Miguel
