Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904774;
	b=pRf1Ixyprks2SFtOxNMfZTJyb5fJlpKkVTFTS8/KFUQb7BBWzQMcD7gunv6R/v0DcAsu
	 48X0L32bFfeuSK1jlL9QTiL+7L5BnNq6LFEom4PKpOndBCQ5OkCsIKEdjPXKjoVQUERhr
	 vG5a5dfot8KwIJtbMzjbk0mmyJPuA93/hg4WUyqSviyTfZL0E2pktCspjTl0Alg1INx6N
	 usBAClo8Ifb2FC8aw1tb4jEty1lcB9PL2mQ4+nwM+sv7i5nV64yWdNKtaUc16obG+KLuM
	 E7HuFr/SOXQWQtP8ETkW3qnub7W9PtEwLyM1korowuk+7NViEpAsR+Q4kp/QokI9+rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
	b=5YMEyCYW3wmkRL8gOQMXJu7qwH8DaEsXiblc1Uy15ca78n1g75OzUA8yjOncF6m5uA3N
	 KLjFLhJmAm/8EGrJH4FFFnNj8ni4JcBAPJep5PQYrOxSTy25kCj/D1mQKzuPtznImGYyX
	 nQOwmBiCNajvpPpL0Rp5maBdJ7/bRSeBzGhLSsg/inrlvLfvBJxi5V4VVjZC/ydEe/JF7
	 bncBP+uafpies7eRBOutACcfzVtOCZX36xBbnuytzu6YvoSLiDSAtTbgwHS8U4edVtvJe
	 m5OT57zR/9jcLPiIvNspGpJx6x0VXWy2BPZBN1f9wjDnQkfoWkkH/5bJTKoiFDNyZ+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJsLLVKD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C74E606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 12:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C74E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJsLLVKD
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8643070b8d8so286539a34.1
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 04:12:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904773; cv=none;
        d=google.com; s=arc-20260327;
        b=P34YGx7dFm+XPjfJvYtzJWmQYkKdMvrWncrG10spAunHssVbGPZTIDmNOE1Z+r3dBt
         neR47b7ZWREZNQ4HElIusVJoav869KgRSR/pC1h6uKb+xAdpbyUPtjr7rw84cqYMB5RM
         tH2oiw6O3OrwhdlHskikMwNafb4KfkXIBSE9lf/okDHBcXnvZIbfSG+vqpNuvk2YzAyQ
         Y5/7YA8ZevJY9Niv1SVYCpK1mKHfpRQUP8kGk14YV7Fz2pnebGv+/WCYLihLZy8fEDKN
         6jKcGlucOZkhCd+CTjW27VmVmjJdRI9ASkWRthAy0xMRjI5JO0eNHG1GaYEw2HmzxKHS
         IRhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        fh=zNEPYGponl1ZYiq99VivnC6T3x6GKBURxUdH645HVUk=;
        b=EBHpoTIUirQXGCqqW3/btoNXZW+TVsn5aP7BOdaPySSsiPJoVZ7tDBY1jLafGx9iIi
         xDkS6QRZCZuRKx2yF8O3O1uzwULkwl+MR0PY9SRwWul10zFsfxVIwGtF0QbVU/0SsvYE
         k+tMLL/p3QW3GNDXBRGiduVHdSBp3RzHU6DL7ccaTtujcQmN81GfINI7071yvGy/RXmb
         v0/F5b8WE6nSirkBGsG3JZu1QJiO75EzUK1wgfO3fLr22Fx++Vzt+5oG1522h4mnpwB7
         YR2HSOfuerBIb2UBq6IBiH6lhgsjkK8Un1o3JSf6QAlVEsYqSZiDCiCoRqpUXvDLhANL
         PZPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904773; x=1797509573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=fJsLLVKDotfd8gdFNm5wcLibM+yXR0C7lA+r/ABvTIO+XlYivld5QWqB98b4nmVS+T
         ZWi4fudHkct9uJTft2zHBjNZcBdfWuUrrSY3aflb9qdVN5G88ic+oLBtSzUdEMBcrDxE
         Wd1jWvQMdF+5uL2tZzsq0vT2feoFWX3FUEKvJ17DJ7dt7HrERPFuZIWCqxRD3g/wH5bM
         SDgVnzL6j6gP9Kcx15hIR7ou7wRDge+KjPc+DUJe5FPllU8tHAadWvA/6XNJISYCgqfW
         K4ktmTh3gt/iwQ42lOllRLDi5seh3zeEu/ZrnwrCMtXuHphGGbbWEdQS2/Sy5gd3xutt
         89mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904773; x=1797509573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D8l1Mlrh6qcfBpIu1g7ooOkUErWInsCbiCAq0UO6wCU=;
        b=crQIyk8Qf3z9N2PB3Z4qv/JWQGnSCH5FOmc9qU8P9owkLuQGIEN5BG/rhuWtPAgnmA
         +fqMBHLKovUdSRc93HhooPM3EmPVYSm6Sc2snXT5EMp7dGb/YzcKj5Nn2CMxCZd56Llg
         Buj8w2Plw3cdtcB89rqbVghidp6KXWJzxEEwWYLY0HTyNysoWvbZgSzOASyUYGXuGiR8
         bJZYAawW8+b9xordo/FSQheXOflXP9wONmC+C9JnGnBjEREdlbPid+jC5aknFeSyCW1f
         n5U3UsDhbRN/U8ZviM68bzfWu7Es6uu/O0zoUaG/EnMXBgyw94ykF5dcZIf4//J7ko4u
         fk0A==
X-Forwarded-Encrypted: i=1; AL+hErFtTecayQH8y10oxlPyo0CyTg4rUooyVaw7phULdexlL6JlanFHyfk7dyxtp7QfJrUkgFy3xOvDmOVLYWIJ9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAM39wGmqKYh8+PC6uCRE58VzV8MH53XRuSfC2AutHj5Msln6i
	xnZN41yWZ07lY3Zggma6FWMpBcnQ9uUHb2nzR0BI3wBOPY59iQ5pzDi82ih7gIOydnwVr/YEIiH
	CJPb+IDa2tK2oqMZu0XC6Y5XpuGgZG7XY+2xX
X-Gm-Gg: AZFdTZdDlyJft+7VxTEOGcx1FvnNuDL0729sTtbBD8PKR0itnKsJlY4d/dU2fv8YG8r
	XDeUJ08lDcQy/bT2AivigIMdmsTLH2aI18lDypdDV54qSdSnBpHPuhuZJfDPlIbgJKyn/EGjyvY
	sqQEIUNA4AzNSA1TBR8JzGSSBUK5AoUWYJs5+M0y5lgAwSCkFO1Cpy7mBHQhvRKU49ewwcZsRVa
	ryWoV+vYNdiNdjRyYSUR8bZD2BOHDJmIvm7PdRvjNCeqZRq+sWjQI9m3tUmEpFhcWFlBXQlfz42
	OPGgtSYUVCS0lgJ68jX0RVLdeA+I7skkVGrGqVDD9YAOzUWYpjV25vuyf5Q7CMxEi63R31s1se8
	SY4G/nG+kSvVxeEZnkqQFCLAU18GsJh/8Cv64M/MAM1/YEXQ5twNHOVQb6wtu9JpkSATnTH5NdI
	dngzBTHDr4Ify6P1N/vXOK8KvKvj3RnS3Uzg7QrJZtToGKXNg/nKnYKK9N1OMtolKbkTengycht
	hR1D9yvnWsz+T/m3foPT5rgO65j/hLyCcyISkI+UvF3MJi+jyAgznsalmcEqx0dgOuR+KQxKcs=
X-Received: by 2002:a05:687c:428c:10b0:4a7:fe04:7dfa with SMTP id
 586e51a60fabf-4f61bdc899bmr3616570fac.0.1796904773320; Thu, 10 Dec 2026
 04:12:53 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:12:39 +0100
X-Gm-Features: Aa3M54rhO1jnT8YebBiCBu4zxBrmeEFjdieEYELsMsW4ldwo9OgJHivcMq-fDIE
Message-ID: <CANiq72myr7hMx4LkOv6D7+gA=AzAsRQP5pR3B+8HTWAUBB0iKA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust: add `#[macro_export_scoped]` for scoped
 declarative macro
To: Gary Guo <gary@garyguo.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Rust's declarative macro scoping rule is confusing because it was
> historically purely textual scoped and the path-based scoping is added as
> an afterthought.
>
> `#[macro_export]` will make the macro available for use outside the crate=
,
> but it also adds the macro to the root of crate. This has the issue where
> it prevents us from cleanly put things in modules where they belong. Macr=
o
> 2.0 is supposed to address this issue, but currently it seems that we are
> unlikely to get macro 2.0 any time soon.
>
> There is a way to approximate the scoping -- hide the macro from the crat=
e
> root using `#[doc(hidden)]`, and then re-export the macro from where they
> are supposed to appear, and undo the `#[doc(hidden)]` with
> `#[doc(inline)]`. We have used this approach for a few macros already.
> This is not fully bullet-proof; users can still reference the items from
> crate root, as it is hidden from documentation but is still present in na=
me
> resolution.
>
> Introduce a macro `#[macro_export_scoped]`, that implements the above
> trick, so people can create new properly-scoped macros easily. Also, adop=
t
> a solution where we assign the macros non-guessable names, and then just
> re-export them under intended name. This removes the possibility of
> using the macro from incorrect path unintentionally.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- tags still welcome for a day or so!

    [ Rebased. Updated the new `alloc/arrayvec.rs` as well. - Miguel ]

I have created a merge commit to keep the cover letter, since it has a
few extra details and serves as an introduction to the feature.

Cheers,
Miguel
