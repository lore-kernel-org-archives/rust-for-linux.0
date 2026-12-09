Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804447;
	b=MtEqGMHWxIIXnvFNoBzgispc8uw/VI1Tb0QGPh308YGqXqzk0P40NIIUAUxQ0mL4976G
	 EWLIUa3Po6/3LBBMAdYYeikgCgsJXDtIZo3OlG487cAjnU4wW0+vZwOANijTv3WuqYVyR
	 KeKCkNDx3PSzA3yPG68MiwO9NozQh97isSYkg6GcnAQgrdvev1q1juYdL0RIInm4y/JEx
	 CPLJ22uNWJb8T64IZHsZZfcd1PiAzaxJRS1ZwW5Wm3Je27lSNX2Se1lWYxqEZsJPF/+LZ
	 YgUft9UhA3uDAAVoomzxcgOdLxJEQWem8ZlVLUqOtgUkKSn+pu8R6jSfp1anARo6gag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804447;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID;
	bh=IZCKp/rrTmakbgpQZTG77dbanryDis80G2Qp0ysukNc=;
	b=vWSBmSWepTbCjXGabINcfbLRaq35eXU8alX/i1gJLMLZLebvOFZrkhITK01ylt+PpiWq
	 p+Bsd9MAn48WmF4lXKIOmUDSamBJjDZ1P7txXJSvz6TQ+fAEtuRryG8uL52gI8BxpQGo0
	 7SskQEa4KijZ18Z+aGfp42+UOssml3qSlFvwSdrmrCs4lT4eMtmOYxSeapwHDfCqcu2XH
	 4tdb/I2gtkrVQGPNYV7K+ksFJ2vnavF0Qf6kc/6Tk9uF0POVCWaM3++qxALTQz8GblSC6
	 sEmC32YxPN6/80jaL3exmZOpDy22PX7QFt3v3fzJ6SFUl1cDj6hMEorLdQ2PV3bp4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqlxS5lZ;
	arc=none smtp.remote-ip=95.215.58.51
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7EF606A31D
	for <rust-for-linux@vger.kernel.org>; Wed,  9 Dec 2026 08:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bqlxS5lZ
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IZCKp/rrTmakbgpQZTG77dbanryDis80G2Qp0ysukNc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796804445; v=1; x=1797409245;
 b=bqlxS5lZ+9XxBjzk0is1wUPCJogtrzfWTzeBvLdMPoyN04nlD69pcZxPOJ5iTt1XE/+oWg1k
 9bwNzQ12U9SYZMJG7+DCHe0SUIr5g8DDWhrV9GHp+ViqrM7NB70I0pyOeyJm0dyZa6dnxbRVRFg
 VBYad0H2pCvATd5sTDH4BlwA=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c09baa6f60403140;
	Wed, 09 Dec 2026 08:20:38 +0000
X-Mizu-Trace-ID: c09baa6f60403140
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Daniel Almeida <daniel.almeida@collabora.com>, Danilo Krummrich <dakr@kernel.org>
Cc: Deborah Brouwer <deborah.brouwer@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur Özkan <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rafael J. Wysocki <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Ke Sun <sunke@kylinos.cn>, rust-for-linux@vger.kernel.org, dri-devel@lists.freedesktop.org, driver-core@lists.linux.dev
Subject: Re: [PATCH v7 00/10] drm/tyr: add VM and BO ioctl support
In-Reply-To: <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev> <1103933C-C9A7-48C8-8890-449313716EB5@collabora.com>
Date: Wed, 09 Dec 2026 08:20:38 +0000
Message-ID: <bdcd1d986e007a67.1796804438@smtp.migadu.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list

On Mon, 2026-11-23 at 19:25 -0300, Daniel Almeida wrote:
> Alvin, can we have your thoughts on this [0]?
>
> See my reply, which is directly applicable to your patchset [1].
>
> — Daniel
>
> [0] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/T/#m14abaa8f4cffe0475a8ee9c1387d61c077ff7533
> [1] https://lore.kernel.org/rust-for-linux/084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com/
>

Hi Daniel,

I rebased the series onto drm-rust-next and it no longer builds. The DRM file
private data can't store a Vm anymore: Vm now has a second lifetime, the
MMU's resource lifetime ('iomem). It is an existential lifetime only
reachable through with_mmu(), so it can't be named in the pool's element
type.

Danilo, you said the pool "can (and should) stay in the drm::File private
data". What did you have in mind?

Best regards,
Alvin
