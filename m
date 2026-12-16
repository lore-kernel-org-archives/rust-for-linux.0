Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444226;
	b=IVjhrYXw1ByZA7n32FG2aLnvYa00/9ZRZSyo9yDyS2p08rfEEvG+9pprNu9GGpOTAbNE
	 aEL3ikLx6e6ejSDWZzyui+WS0vCiNSdDBlAzhTNgTBHkTuja/Zx2Gifvtd8Agyjd1LEPw
	 DA8+XIVNMdp1VwV/wrVvyfVkjww329IksXvj+T45A5NDIaS2hNwmi6QQEKO/UxIPpDnBr
	 VqBTEtDiMQVXo9f2eie428ZIVqbarGC9RNOm6QXJ5JyiCH/SKadlQ2eol6/f8j5/lrJbK
	 SB49r1q/oIyU6JA6eu7mF3pm/LIJ3kJFwaYpnfuFi6aLZA9dGIOLBjKWwsXEnpmKMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
	b=MoPvckG3+Lvsb/APXW31P1WVxCMs2yiphsqmXApT8YRejKLv59anJPMfR4vP88m/DPgd
	 D6lkeJoZ0kysfhXYwTCLtyV9OxkScKdMgwT68gvknUH1VXZ4O1WMaOMKrbUpGUYADpNSn
	 rHZoEyH348zqwLZPtBL0J07cTiSrmmeTi7bQ+wUd46V/kkcT7c8UEWDxx4JwOZvv+KfyA
	 g7H5YJtf+xXW6DkgVOQRegKpYdutZORXKLQVsTtxDEIEdB0DjDQM3w+27sM3KPWuzwmfb
	 SGlDN7QcCvnTURXX29Yf2W4D9WhLkhvPr7NK0UIa4wDum602MiYrZhtn7CKWVBXlMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AD060A381E
	for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 18:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27AD060A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8rTerMV
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f146d5607aso11755ad.0
        for <rust-for-linux@vger.kernel.org>; Wed, 16 Dec 2026 10:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444225; x=1798049025; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=n8rTerMVKpBfiXmW8Gnt6EfVFAk2ow+nO89re3nu05Yu7oElQoaJWPITeY3lYRK53g
         bSbN5nY9MIICBzYnBjKnYak6dX/EE5gtdf67fbSNeoZhBkTzEVW6vZZtGeVhdzmANHGe
         ZZgotQiyvTq/QcZMWGndchwU/dn5U0ugEOR6xi96xAdzsrWc6PE3nPAqVCUIPQuPUMBV
         h1bfEoKvFJ9lhQDi1g3xMWYahnnVRzc2T3eL/fs1801B/Kf60Dh/4kAzZHU0CWV3Aip4
         Mmqr4mT58/x0z5txKi5qN0Wak/l0h/JiTQJV2mItsitTaYfkIOJSeOlEqhsVtxGE7c1S
         jr3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444225; x=1798049025;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DI3B3gIJV0MP8j5n/8GiNtfvmUPhTJANi1BfKIsfC54=;
        b=XxbiPBo6KxmDrPdmOwpDbEO76+wSplNm7WZy+VxpHX31ulNpw1Yb2thUBsKRX2GSz4
         gTz+hUbTtj/6Adxr0uwkWrrH5eokmNW+JVgCtzOBjd4RuSNuKjqKXuokRv/ZNyTc/9L3
         G30H9JCo285SSRmjzZt1uaCVWIP1UGT8wwb0UiyW0OubeLNv6c+6uwlxi+KX0b0054zb
         618F/Y7zpnvRwAMIgc6VGI8mR5seZcUn3bkw7oaJsB3FFNpczWj1vWtYBs01Qp78GByD
         NnY0Hw8Exd0CNHOy9Zhb0+h9GMqWlL3KEy1Y7mjVKFxDR+GJnlAmxliP0WfmBIBVHidu
         Kniw==
X-Forwarded-Encrypted: i=1; AL+hErGK7GvSNc09BnRMXmhZo5rLQPvlRm9VvVSJV0QL7EKf08SHA7hIbCXiWCe7DITZ/5aHiYHtQ/6pARpKjSs8Rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYMjhqd6S3XRFAaC2eaHixnjwEYllLa6cLFgu7fWESiCtzhUQ8
	Rq+VFBvZb+mMEzsbWppFrRoMjbkXw0481yGVYRKa8gCzsoHT0Ay4IEUWuA0Q2hiiv69g6YIV/bd
	Xqc6JMw==
X-Gm-Gg: AZFdTZekoVVF7VyqFylj1OojVtEvBXN0+wrGllHkRuS/aZJpli3k9tOyCkxvIcJIPxp
	oZhNqxZahWQUMBINC5/Rs6CYtPDdRoZrIZ2bcbr5QhIOtTTZ0TE/UhiT/TOojvxQph5+OUn1GI5
	VRSz5reYeP15haQ55pxt2BNTY1tOqGR8jD8d9HWyeyWyrLDF/H58wKhW/kukA3XBtwETDt4lGd2
	ldXIA+JnsYig206kg2dO9PMbdwHk8EhlyYzUcd3jLQV3iiDAxWuMeCo7dRMvp3ODQg7uzB5wPfc
	5uZLSTPWljIuBoA//tgoUI1QhjFFGdtC+/IbI7Y3QrchQATXiS6GR4RcijwQwzeArDsFQHekGSK
	JiTN2Kg2cdKOvTaaniSGpoj0unteBM0QwJ0V/VI02NA10w+yDj5z8KO95HD/bw4p1ETbcKt/FAP
	9R4radPeqnGyQf5xJOE46K6qRxqbU05q59GvWPbvtlQNFJ8SC0V9lV+oMUW6Xv9pjTMed/CQpwZ
	Q5uxOma3OjalWfgmSOK/XwW2kzvC39nX/SF19AokywYD1q7Tp/Ffqj9AmQ6gwjGtOINghoU+RGN
	JPUhJqFRUKcweB79JDy9tXrWQu+A7Bmxqteo3d/ynk68uonWb71GqRI/Ohu3fxY9pbImlDRZWMi
	BGRhx9sh+UZRBHJiUk3BtjnRJD8KlnD1JUFIrE0DAIenuWLb6rr8AgU35D1sYGpm+gYO5kKy4ej
	GHNAb3jkKrSaXE8t2+nMJn7wqlbgYDa5sut5rwDLpAmLBmcRMFwuQei7xR1RrNxWnmEZERQyx48
	D3Mfkqxv+KLBDUwzQk=
X-Received: by 2002:a17:902:f549:b0:2d0:1aaf:daec with SMTP id d9443c01a7336-2f53decb28cmr308665ad.9.1797444225028;
        Wed, 16 Dec 2026 10:03:45 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm3285318a91.14.2026.12.16.10.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:03:44 -0800 (PST)
Date: Wed, 16 Dec 2026 18:03:40 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] rust_binder: use KVVec for procs in ioctl_freeze()
Message-ID: <ayLSfC5BV-9iKOVk@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-3-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:26PM +0000, Alice Ryhl wrote:
> `ioctl_freeze()` currently collects all matching `Process` objects for
> the target PID into a `KVec`, but a process can open binder arbitrarily
> many times (up to `RLIMIT_NOFILE` / `fs.file-max`), allowing `procs` to
> exceed `KMALLOC_MAX_SIZE` (4 MiB) and trigger `WARN_ON_ONCE` in
> `___kmalloc_large_node()`. Thus, switch to kvmalloc().
> 
> Even with `KVVec`, a machine with sufficient RAM and fd limits could
> technically allow a process to hold over 268M open binder fds and grow
> `procs` past `kvmalloc()`'s `INT_MAX` (2 GiB) limit. Thus, switch
> `procs` to `KVVec` with `__GFP_NOWARN` so both warnings are avoided and
> the allocation fails cleanly with `ENOMEM`.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
