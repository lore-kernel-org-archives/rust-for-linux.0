Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048372;
	b=d7k378iwYBSTV0B2xWQAYoyDlHg5jdUjcAsNxGtG9FaSCNGOdHN5JWdqSU9X83M3PrBc
	 OqmgbnpozbX/lXn4BI/7BluillRyorlTzFfQh/Altzhe+JyRdDMOeCpJ3w8o1Q0yI4Wbo
	 kWWF5IwvYSAoHszkeBUz7KXdomV0mnlgOacNpNmd2jyWm4EBsdIEOc/U+hU7tdvMvO4Eb
	 ZCBj1LI0jGz8T5odtzOGMdf4laECZuN48+24y9VwoqCgoTEE9K25gohvuZrZoLI5LgQnE
	 3/68e+BdvsSUqaWZU19KztXV+W4OtO3sMqTK5XZU3tUtJMBOVqtz78ll9aWyrkZ4xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=1m78Zn5Q4wckBntcz1Ci/TnX+XDTgB3KhglGZK9Ayuo=;
	b=cXhU2vZruq8p1zJoMjbdv5JcChRrxzZVku9EXPrv3l5ycL45nnhEn+7qaRtg/2gabHP7
	 EYGN82CpzaUYq9wY8ly6j1BMYgnduudhswyrKCt/hw+mfFf9EyDSRZYyFr2rr4wEgpxgL
	 Cg9IpwS2irwvC80uy/b30yCpazItslC0n8MxeD6xmvNmFVmlKKx7Cb++gnwbHsOQ2dqnH
	 f8iVLXuyysprj7aWzUTeOMOyGD+AOnJIHLPT+tKqdNsDECWHzAlC/OctpX+uIJD04Po0W
	 BkLV8yXPMZFKxrzG4/pJwP7vVCarrJD/8y3HnEzbYSPyu0YS48lBRBETry0uj9d/RZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=VMDQp9JQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i9QLW9jG;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64185606A329
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 14:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64185606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=VMDQp9JQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i9QLW9jG
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 50ECEEC5CC2
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 09:19:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 30 Nov 2026 09:19:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796048370;
	 x=1796134770; bh=1m78Zn5Q4wckBntcz1Ci/TnX+XDTgB3KhglGZK9Ayuo=; b=
	VMDQp9JQ9slHUZMjx/R0KcT7ivPjFx4v6t2k+/VudZvQEpAst8E6eSzgzHeGCT31
	MaS1ZYpMctvMez/4dhbHHiRq5vM8SdxE7X66Lsg1GfNH5vAX+PL9O+r+bvWqGZex
	NTWZEq3r/m2aYGv8e0APBvI6NUvFhVKDKWTxuBjbdpHzCQF42KYoyElYcVOdHwUF
	2k9deblmcud6CF+cBTgwilzyXNJRuEINvI9UMLuY/In+5oLNAQMe1JKEI0I2i+90
	jJbEFzppfy7bvkksm7ZwCvkEy9Wz8KcGNqEPfwU19VZnbojOET1uLIoZ5WA28kPo
	3dKwVUtxdBHaBCk0MR8FNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796048370; x=
	1796134770; bh=1m78Zn5Q4wckBntcz1Ci/TnX+XDTgB3KhglGZK9Ayuo=; b=i
	9QLW9jGHn4kmveuNUqUmGRceB+jPP6BgYO9F1Iyl55E53u9QDsT8P/Ne+gy+v4To
	UbO4oRjF4lHXVMHg/A1wIDb4igGihUcS0oMUvLb7WIpa26/JZsu8VkmRTEn4v0y2
	jb+zc/TH53hWVsnFUXpJRvfXWYNauzTVUwUPR7PRT/IlvHFdv9L3ZgADW/mNL9Qp
	dwI6FV6bf26z2MR5/zJd+Tv5FoOhIdkXS7MFc1/53eric2AMeVsJiQrh6+tPCDJ1
	ZHlcBRxNeyX6+Og1W1okwBn6KrmyCSHlA4XGEZr0TDX4vPNsIF0uTLxYqxKRIjlL
	FnrSFLJokP8z/2OsAbeuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796048370; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PHJ1c3QtZm9yLWxpbnV4QHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:SCyYi1Up7PdCpUaghdcF2c8ThSYLGoAUG9jzyFT+Irzt3/T
	Ev6mIc2wOQGebcriNKVs+k9KEm22XvJZKhLW+aCqkCfGYm4VoJz7A7tFTy4xiYl7
	GfmX0I4k+UZQhQsFPLFdT1K4S0sviPpowqkPBCv3KUvn5yaaGhKhdnIlIhNbLPi5
	jR7srcg4/jb9/TX4k12dKvDbpP2jRo3+1cMjpx0CrElAHac1nC1NBF/ajBJSUfXU
	huDO5lZAfu78Qi+P+0DzFucKPwpXhdJX0gcRLvosYcLFPzS1QFur/N0m5z/xW8f8
	2o7XRsCrb04y6+w3UtfF2LZXrmugJ/4PoWTdMhQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uIRkuvt+wzeO6vKmaTZlyHEKwdegdiPKnx8YjYV1dcg=:E/NEtkj3V4uI24dk5MvMcmgAdH6KDxTWvpe34ySrMVI=;
X-ME-Sender: <xms:8YUNa0RpGTWPLrFfHOh3fcrgsSR2Rl0a_24n4f3ppnXVkvGKzUxW8A>
    <xme:8YUNa6iFPRA1I52cYGRCTR85HJYnmLZDR1cTE4jk7lAv5xxK4Pv_K4N7kPJvgO7K-
    UH7lah2uhTL954fcgtCGHFX6eg9tFRuOCKfXuCQndpUGKG84YgjN9Vb>
X-ME-Received: <xmr:8YUNawj4xWFZYD-Ogk6s0aq291Hxv2jjWuaTDDMsxQCxs3LXd6994v9rxtL9BiSs4TYIxfjpty_Qu08PlAVbXlrdU0dt-XehjbE>
X-ME-Proxy-Cause: dmFkZTF07FGzDuFqTq0JI4uVybVN74Z0DXOlQhsa9ss9xTlgdDaNEsf7VepRlpbbN39VJe
    mMQ1oKLYiM4V1Qw/2ji6lKJenv2BWvWj7/mmoDt0x5naKHIir+/I6O4joGPcfx0jqUHVk4
    QWCwQ3U16+FqhmWrYYNTPM0l66zuDUO1rDNbJQxiDLlnWLqbuWUuvODhOT1YKfitwLFjvm
    5xbUSaI68VOHoS9rFvdLp7vMABFCjw1ynEQmQXFHRjxMdckelTiiNA1SR2F6rBTr0a7qNC
    AUplAoc7M9jXuJWodPWlWC2TpG1GF06OeXQKZXSTMxBB+Y4u+nGzKR98wEqUM8ZfUqyASd
    SJq92gofteWV6/lKvOTBbO39dn0pV89wGsuhEYdqN0uAbvcj09P8db8jvKeAN8bcVZOth8
    VfEjOOrmopFhWfJuUO1J47xSzF1adeP/OPs0OGf7lfzbNQTfTCKtU9LUsDue1XdJbtaveu
    hU04jj7kykh5cCYcEiDLd5ZGJ+YbJeBUGXMvVdGS7WSGygfq6H81+Yh0hitqvuCjsDOgAJ
    OlgnZ1alZdOPUs+fU5cKGlPFhJXr+wVreQfp3A3T1HIZfrz1jWGXLMPZUalLjsxNGT0Ixk
    4P2d28bVXdcQNZjkCgNe7bsZq6gxVn5RnKCFwjzhbPbPuo3j3TcVhrtaovZg
X-ME-Proxy: <xmx:8YUNa6ZinHddcYEJxuWZ0mMFeelLPcWgnOLNAQ02BQ8_CFEW4J3c7A>
    <xmx:8YUNaxXk9e5gjJytThL71TpvzSI_1NXYET8w-o-frewLITFDYCfIJQ>
    <xmx:8YUNa5ix7yZbzfx_-wjq1E6WzZDm2_1nZa9twRw9yEqqFzN-1KCbaA>
    <xmx:8YUNa0k3Y4tJ_ZuFXs9vSg_Wf_W5nIAkV1wRMOXp_HTyV9e8NGBi5w>
    <xmx:8oUNa0bkGG7YNHvcYKCxQkAfRZ1M-1cnFr7L-IIJlh4qAMvsRryhcTtC>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 09:19:29 -0500 (EST)
Date: Mon, 30 Nov 2026 15:19:27 +0100
From: Janne Grunau <j@jannau.net>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
Message-ID: <20261130141927.GC41778@robin.jannau.net>
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
 <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 01:32:18PM +0100, Alice Ryhl wrote:
> On Mon, Nov 30, 2026 at 12:48 PM Miguel Ojeda
> <miguel.ojeda.sandonis@gmail.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 11:18 AM Alice Ryhl <aliceryhl@google.com> wrote:
> > >
> > > While teaching the Rust for Linux course,
> >
> > Without context, people will not know what course it means. Maybe add
> > the company name?
> 
> Yeah I worded this "my" elsewhere but forgot to do so here.
> 
> > > integer, so it's not clear what values about i32::MAX would mean.
> >
> > "above"
> >
> > > This means that there are two ways of returning a
> > > negative value to userspace (either Err(err) or Ok(-x)), and that
> > > userspace cannot distinguish whether the driver did one or the other.
> >
> > Yeah, I am not thrilled about having two ways that look different but
> > do the same.
> 
> Well, I don't think the current behavior that has errornous behavior
> is great either. Perhaps we can just return Result<()>, but I am not
> sure if any DRM drivers actually need non-zero return value.

drm_ioctl() is annotated to return "Zero on success, negative error code
on failure." [1] so it should be safe to switch to Result<()>.
I verified that it's true for the asahi downstream driver. A quick
verification of panthor's (and nouveau's?) ioctl wouldn't hurt but I'd
be surprised if those return values other than 0 on success.
So it should be safe to return Result<()> at least for now but I
wouldn't expect this to change.
The drm_ioctl implementation had since forever (the git root commit in
2005) a debug log statement on non-zero ioctl return values.

Janne

Link: https://www.kernel.org/doc/html/v4.11/gpu/drm-internals.html#c.drm_ioctl [1]
