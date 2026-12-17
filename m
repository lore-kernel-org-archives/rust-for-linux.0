Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534525;
	b=bog6bF5op2LiKCEVw3z8jUeQVX6+k+pdUHPUQmjvmhPxO/3Z7yY30y5wJj/4yeNR7N59
	 ik272Tfg8K0P8IaeAcKT1TKGMUAWzw5SNYapRt9Oerc1qETwtKSI8s4NiLCxgoFFNWazY
	 LuS1EpIdWRfYmy9X6pB4b/iR91MDaPErodUKGCbLG+2pC2nVhDKYioueGgEZSe/ZbWm1B
	 NGNwADrzZweHdU0JeHV+eVJpjZPKGEPacYsRo+SVLJescsLYJQCenuVT5aZ6GhFsYrBOH
	 jCP7T031F8g/q1vWnv83wSxxJvPJEqtkBzYSlfT+F+GxH84G14kFc4gxqoBBmuGYbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
	b=0PSvpCIyOsW+lIup85aKTts8WOnHIaXYxB8jomIOnau6rq0wLeK28h3SkyhURWhbgrxn
	 vujGLnmf2878pTVHWb+TiCnRGxNhFyNjtJNvCAY3CkbjUl1KRD5u0DFFpYhbgrCHBhd0b
	 zQqZ/jned1lT27HIpPW2ch6AUXCTjSSPoe2u8baRB72Wk9fwQrxj831crkP+O77BTXBYk
	 yxwIUyqcj7IIHMXKd0BYlQdJLMMGYs8riYnpaKG7rqxkQROaNfjvsXe0BnxP6QB3YReIZ
	 XzPuJD3i6FCTjIJoEYC6KXEMzOfxpIbBVJnw/tzg4WybK9ljgom50yPzSkUKKoQ12sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB5E606A329
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 19:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB5E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so4825ad.1
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 11:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534524; x=1798139324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=b1toCud069oXnvbbwygac65PM1D1BI8f09D4RkOO2gKEFyN+vUCc57tKvd9NN/Fyws
         roSV2NxaBLiYXYX3ejRR+tMIATgPXkij/m9n+GGdrx4Mwc0YIBzUu9HcqQenOclhL0/x
         BkVgZ5Q6OGuevEW/vEnqz+FSUZD/BM/ALUCq/nFQRI+0QeTZI4WQD/nDMd0Bs6fMJtw8
         6vHTG23n3Kx0ihpO0W0vn0nw2mHKxufyompHARQv3yb57/Qrk8wG3X6rZwKHbPDrLAij
         tWjZZOjlyBP+cQbdyXjdVAeoJSvNhV4N5VW0ZqFf1Zf9ojsQUfO2PyJFCA3hXk36jyUF
         C7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534524; x=1798139324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=I40pvndMmlVatN22P3RYBxfZpodJCq4rP7HYjmlwMGpryKXV8gocH9RFnMwh2acl2e
         5uuZqG2ffHgdyeTo/EtQB89z+kAgrm2bDooNcWsJ8kilfkyG55xH+i+1FfJ9+Zx1ZdDN
         HxykFmGmfIk76BpWbkJNFYdELobybNfpuYcuAo6zmuBCXph7aN9vdEBriGiqzTriqAJG
         2bHswn31U+35ac2FkYGcHLHFvc6382ettlYMEVjPABWrHdjBXWn8qKk0ycW8FfRUm+B0
         hT/XabKCKjQKO5V//HYYYXF+a9+Ua/shzhEPifUdBLbSI4lV+8goBs3DfLKJnWHKh+Al
         qLPg==
X-Forwarded-Encrypted: i=1; AL+hErFfgMb4v5TZ+Tz2SYu/yj0tUdlU12buajJPQ4RTIjSnVlv9NYm1tFabjvH3/OQffMP9wJHdFrfIycwf75wmjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpiaU7fwbpDwC06Gn2DqL1elGbjRWmfJx/q/Elq5kZttHKZs1t
	Op9fDDYAO2PyQk1zyjSeSYXGCIltcg43+k3wMX4HNqcHRBRw67pr0qG3bWWt4kpUlA==
X-Gm-Gg: AZFdTZfGsGgnXGvIEyR4hABfE0LFAeY0fFiUpPHdGigabKtjWpTCrUZdCb0IcZ3H+NJ
	UF51UH9CbLZDnXWceRw4hNWjjvbgMfQTJgmNmoHgbzCzwDrrk8tsk34Cu/1Ue6c/GX7rIQ2Qdgp
	AAWSIdbFv4ma2v2ejpmXUyFuZEPfoVHHoQG0ONrVtCYE2gw1Zbd93PvrWc657FmXdB3GPfxZRlT
	GuShbf8wD0mgGmDuscxhQGI0RrttCgMcCVw+xi2jZAmiw2R2witPe+w6bixqtm9kamjFuvtRwPM
	plERemuLMiwJaXXUvbTIzKbqJ3ovIk9csC3zueVvc/Kai0TUBriZfaDR0O6MV89Di8xqkYHx5+U
	j7E7WU5Yhn5z65mkIUYXaFG5wgIjnMELAkQhCSvN7fv5UjIkor/0bby1hm/1WKnvuWq+8sggZrv
	vPRMnXrPBCIJeUSAVxfV4HlvCd/7nt0RZcyC2GmNy1HBNXFytiZ6BwvbTnXqHgCX5+YtjfmOask
	zoFP00bYxSJ76mguLRBOjxx+pDlqRX+Xd8GCzCgDdFePNtna0JoG8fX1kqS6MeDDKQLYbzmL+Ja
	M8cdIFKpDfusKsQjdsUiZvfYSlbKsWGEoK6cxGZ4bMji/1Wu4ONBxSTvZ4TaMyDQwNQnmg3k06f
	Q6L0t/Wh3PIgFv/TNMPr+MvktDWANVI0rnFh2FIz3iA1+6LKWRaug8pqbWZuEXk/KkxWoRHiYa9
	75SHBzW0wePDXqqrWqt1jNa9FQJ7610L3uAhKa/hAy3Ihrk4jhKvEE0IYVbFNcksE+sgRZcEsoG
	qnSLd+E2oRaVqlj+i4=
X-Received: by 2002:a17:902:c40d:b0:2df:42af:2f9f with SMTP id d9443c01a7336-2f568b79342mr152385ad.1.1797534523653;
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm80736215ad.64.2026.12.17.11.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Date: Thu, 17 Dec 2026 19:08:38 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl
 argument copies
Message-ID: <ayQzNqIVvTknqAmb@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:14AM +0800, Shengqiang Zeng wrote:
> The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
> to userspace fails, or when the BINDER_SET_MAX_THREADS and
> BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
> EFAULT from the user access helpers for these cases.

Really? Then it sounds like the C version was propagating the wrong
errno. Let's keep the correct EFAULT values here.

> 
> Map copy errors to EINVAL at those three call sites to preserve the
> existing ioctl behaviour. Errors from set_as_manager() continue to
> propagate directly. set_max_threads() only updates the thread limit and
> cannot fail.

Yeah, let's skip this patch please. We don't need strict parity with C
errnos, specially if they are wrong. NAK.

--
Carlos Llamas
