Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133601;
	b=jjdIy0QuLUJAXqzaKYrMgSNVamufbcacdTfctCh+XESJBiBCoU5Jg6gGfYJzPl8+DwPn
	 6C3wWbLGic6xYr4nqb7sB5KjRqoFaxZdqlaNNVoijVYUudl/XZkSBNrGCScPzL4VfD9fC
	 6Q8Glfl2HN3VQZViTw2fKGUOE9ArN2g9RahO/UbQymlf/8GKGCa9OmQ9vDV8811gLeS8g
	 g6CRnwcKz3F+x9DJbvosI1AP8FfXWL+4hRPYWpEO/yZbVI3LYA1o5cFUobT/oRDexL9Z7
	 Uvs347cgj15CmWcYgLk9PDDfHhRRlPVZDHVkFwqnEAhfazZktiVz7m5x8wCETeCVtFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133601;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ZohoMailClient;
	bh=hHFdw9QoZ1FbJUwytOdAyCCLuOaQRFAXZGJ6oetgeMo=;
	b=BiUTGpJDW8IutUfnUAF4Qhug0LmJnXSgGdBoLZKCpvqEN+sWB/08FXGc3u/W6ndHUSwn
	 ugWk3+3R8igYvdOhjDi89534mj8UyApbR3SOOvsUwBS928P267Vmxbwww8ylVFthSiNJt
	 mRN30/eR3uG/srdZoCa4kvmH+KbOP4HJRbKgpxNfZvsFIhwEEvB5zrCDcRfpg7gyTvGYl
	 jewh0CNJ+2iXR86MWQprGs1JgGbVgQZhzEAXfyx6GneGL4QZunRBS6raWZMgUpJfqeaMS
	 jtPnA0Lrn4j9hryY2W+omBU3QbLk2iSpT5hlDMMaJK7JB5DHcs2YqqEI158dd7U7siQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BFLnDFrW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465B8606A327;
	Tue,  1 Dec 2026 14:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465B8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BFLnDFrW
ARC-Seal: i=1; a=rsa-sha256; t=1796133567; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AAOFOelcv1N1zdI8INn4qsbThOE8YAnFVMUtecFYyMQ5ajFGBo7ZizTZnrxs49RkciPotah7orIeMZ+TiHC7G4pDgQedgem3Ict/8rBk3J2QhnxOuDpjCrtRZjCmCIr1Qol7D4EEPr8xTowhrc7kjD3x7IMaYZ8cKJHtQtJuNug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796133567; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hHFdw9QoZ1FbJUwytOdAyCCLuOaQRFAXZGJ6oetgeMo=; 
	b=lAzaKXNs0dZcMrURdtVmB7CausWR/XYOWRORn7y4YUBRUTsEeSCjC95uxb8CV5NmzJpYj4KrDm8Gx4Z8rVzs7upEz9/3xYN+RrKbGSx2HvzU3jpRX6OSAVJPpo91DudJsF7f9eLQNAOgVWWcKNinB9fCs+e3i6sl9izxToDyqdA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=BFLnDFrWn1dh6YPzpafeLlXPs7TGwGVj7RM3mdMIkcZ9T+jcUwaEU9D1o5065SQgWZzeq8wkIesBQhQGTrmAHoaEapGr0HVVOlwrOMRB+wA506WZwqEo65HGec2/J1qiVzD6a6Cjy+95Fnna4pPW7rz2Y6sOrcNwb1aAmwyQAfQ=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=hHFdw9QoZ1FbJUwytOdAyCCLuOaQRFAXZGJ6oetgeMo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796133565035438.41352193134037;
	Tue, 1 Dec 2026 05:59:25 -0800 (PST)
From: Daniel Almeida <daniel.almeida@collabora.com>
To: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125-b4-tyr-as-casts-v1-0-2b2f53164d86@collabora.com>
References: <20261125-b4-tyr-as-casts-v1-0-2b2f53164d86@collabora.com>
Subject: Re: [PATCH 00/13] drm/tyr: reduce the number of `as` casts
Message-Id: <179613353199.3358781.3979454347710163526.b4-ty@b4>
Date: Tue, 01 Dec 2026 10:58:51 -0300
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

On Wed, 25 Nov 2026 19:46:51 -0300, Daniel Almeida wrote:
> drm/tyr: reduce the number of `as` casts
> 
> An `as` cast silently drops the bits that do not fit the target type,
> and nothing at the cast shows whether that can happen. Tyr has 86 of
> them, as counted by `clippy::as_conversions`. This series removes 62.
> 
> Patches 1 to 4 change the type a value is kept in, so that it needs no
> cast. Patches 5 to 8 use what the kernel already provides:
> `SizeConstants`, `From`, `FromSafeCast`, `cv!` and the `all_bits()` of
> `impl_flags!`. Patches 10 and 11 move repeated casts into one place.
> 
> [...]

Applied to drm-rust-next, thanks!

[01/13] drm/tyr: convert SeatInfo::slot from u8 to usize
        commit: 2516151e6991240409286ddcce0303ef58989cf8
[02/13] drm/tyr: convert VmAsData::va_bits from u8 to u32
        commit: a81bfbb59fb8e366940745393a9f3ea9e1c1c7c1
[03/13] drm/tyr: convert the lock region exponents from u8 to u32
        commit: 276390084eb3b9a2997146b998e3a88d2d17cba7
[04/13] drm/tyr: convert EntryHeader to `bitfield!`
        commit: 3bcd68a9ae28facac7702a511c94be87d04f713d
[05/13] drm/tyr: use SizeConstants for the u32 and u64 size constants
        commit: e823dafce11aa766e5b2d66747a6499184de6975
[06/13] drm/tyr: replace lossless `as` casts with From and FromSafeCast
        commit: 63be871b54a4f7fb91eedccca9f17b7c0cf877ac
[07/13] drm/tyr: use `cv!` for constant conversions
        commit: 3452878e6c5655353c4ed786bc9b50e46e7e11aa
[08/13] drm/tyr: use VmMapFlags::all_bits() to validate map flags
        commit: 3907aa0c69d4d04ae97bb512ef6756de523a8ebe
[09/13] drm/tyr: justify the casts of enums to their integer value
        commit: c0a5f20ce4e0e92143966bb1f2e27ccba502412e
[10/13] drm/tyr: add split_u64() for the 64-bit register values
        commit: fc056d093c091c707b5df95887d0f0edbd73f398
[11/13] drm/tyr: return usize from get_pgsize()
        commit: 5be8e8a09c72d9d7c2dc74c97b56fe746f805e01
[12/13] drm/tyr: justify the physical address cast in pt_map()
        commit: 9df201bd6c85ab606060cff899591aeaf6bbcdef
[13/13] drm/tyr: deny `clippy::as_conversions`
        commit: 9ef5b2194e283d6cb52e9feca115160fd7acd416

