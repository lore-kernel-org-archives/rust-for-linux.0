Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295001;
	b=kJxqzDKji9SUVkRbqNcHuqwy+42Px14DpO8zuaDiyQPtSAV4lOmaCg8WWaTjruPegraR
	 +X5gk2dlAwPRX940kgoKKtdvRNLqWAblW5h6BkmoTlarNpkTgbp8v8ll8i9FYnPJU3ZOS
	 p0m3D9qN8HTlrbmtJt4j8DJ1C1C39NkBC5YDovxYdspE4qojCE7nN3sziihAetPog5lDf
	 Ns0Cr1bmBLLIrsXX43itX7b3aoEAx0puuz2caidZygSIBYcAVnwz7lfzZRBeulGuvGr8O
	 DrEI7WQC9BlnXNiHz5rVFd3iDdTkgSONzsu9r9j6dWfYzwcSZ4miqDTTRpEtbhRjO0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
	b=HD8txnfk5fPTsXkfYS9SBBxOXqOn34dvzAd2R5PlXkcoX3y7QR6oUS1Dk9mMOkfkUWmy
	 qDLW7kC5A8LZa7AIQ6reaIaGD5ieZ1n9QSFqOkvPNrwOPdZzAeeI7HvMCcfoHdAg4Fvb8
	 eYqhTU+Pe8czygirkAv/078vVCeNBM6Ak2pX/iB99NQ3sZGFpkHIKH8UzN/KiXRByzsKy
	 H8pUBM5b4+RwYkSQiP+//9j2F82lKQ/xCgrDSStXxZq0UP20s/2q9hukZ3hKX6InOSqyV
	 PdAH5Va/tzAIcgDs/wvudtZWlALV2MYNITV/+4NUPXZ9YsVuRZ4mkiIg6vQgJhU0bvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C39606A32C
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C39606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ND2yDU9J
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff61583c8so155641fa.2
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 02:50:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294999; cv=none;
        d=google.com; s=arc-20260327;
        b=g+1TQVS7uF3qGXpbjFdNJDnALty3MFJe/gn4lca6pwE8knwshA1IIxtT1eKilgSYXK
         wUWYefZyqcje0sBn//Lb1TErIZFDwcUnyejnk4Mg0fHv3kSExy1wAKU+atN9k7aTnJ1h
         22u3+XgyZueKQuhQdFckl/xdiFo20Ea5/7vMDhlu4wVynrvdMVgf732vaaxBwRf7UIC1
         DzOBLapNdqsl98Kfk4FHbtrHckzGcmMuZk279WCAekb/h4XUsRwaJtyqamiXN3qG849z
         cTb+GizB8Igd8p6MaeQHRDmb29ZtLYlkC/ioVn5JmbMVvo5+DoZU8ULsOzcAoTIQS4Ly
         7xNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        fh=S7+AFMBeioKv0g6VR7Q4CAGhSiLDvvySP7C360wKaWs=;
        b=WQzuK1Nq4JFzOK6ZPTHtuviSR5p3o1ywo6PR30r+jlWZeyLNYhxuGT3gTlT/LVoTvH
         9mdEdXSdkLiqetKQdqCNNbTO/eKMdhG4waduGc3PE3cuBvLcmt97U5kRocBCFFeOJqTw
         KoHkwSYC07DxLMfEV7RexAschRwqwb8O0cWVs3U/5qjYFHwinnGREDSLZBvY5TOtEB1F
         hDeK0kkhJFmXzPcLnXe//6Cn7Px4LBRhGJgaot/skDPSS2A3D+BPn38M6lAnRygGoyBn
         aurjQicNkXBQWUUTbNG9JMnp4k8cuRQo4RTmbuAYW7/tHntIlRKAS40b7UPVXo+oEwW4
         OasA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294999; x=1796899799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=ND2yDU9JgrAWBDkEy5IXZLSUMILvMn6auvzp5PAXj1wPwZhrq7Q/cLOyXDjg9yQDvd
         7WvBChHPkc+wNymQbrnHP9Nv/Y2hOBNEtzh1I84GgcXWwBI29Usn9dtFKOetBpdi3djj
         0IFdWc8DQhju7Q3P+r92E7uPA8C1SHwcdpx+b/LGqla3QnAWBowdMbzERmsvIzcWja+S
         RZec7XbYA2quAlDGDaubOppqkYcG+YU1+rdtE/opKc3j+XxrfAcIVIRY6yGVJWAWo6KS
         xHnBGmP3sVpWEmqGlwslskigSRJNNaQxmXHCiwczbYHwqzezdv7CQtxQxBGCItml/8Zs
         tvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294999; x=1796899799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rE6SJ/Bwpim8z4oOvB4YqoWDvcUTGHhX0SazcEnQtNg=;
        b=omMj18+cSqmMf10S2toTN3UlsrwK4TR5skHZkAD8CgKhdA5CQ4K8xfQnojsBbb9Jcx
         2w1/yEvp/fWvhLkldbu4NP+r0qnmbjzoNMD4C4OQ1mTPdq1NAEDCkDkrLCttKt94tS0Q
         XKGBo5/CSCiCLvfxTAm/OB6ft1gqAWAqcvsvOqE6znehh+CLVPf9+y8QSeYSuEBQSPFl
         EIktVbIKmgM8bGfLMe9cou4T/xy3xhHd0aGqsEOuP2L3/NzupRKRga3vAnGPm5sGauJZ
         D1DqEua4f4G2dxDPjJYNFBZ9gu095VGGFZ8BTJZz6iUqSwhEP7zFcEmRwJoNCXOBUiI7
         spNA==
X-Forwarded-Encrypted: i=1; AL+hErFIt/YSI5b8jidDHHDfgP6H8wnToSzpOP3GXvinDOe85zld7rpntARJIetnUXO4yVPGFDG2EB71xFYRjONJBQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8moNf8ZNaI4iXrpINxXmpcv1ZVuhOcPJYInlw6dTXY/xR8dNZF
	GKL/Jvy6vFOSkkjlywSCbpcK+8WcwJJmDJvazY2OU2yg055/G0Svb0ZnGAwcGOLkv6xBsRIRyAL
	xRpSTnnYTL5iHy8jSFQT9HLOy+BSA+Da4eA==
X-Gm-Gg: AZFdTZdy+teeyk+cX/pp33jsoTuoP4hDyAovjZ0hc+vNHyUsMmigUeVm7xCtJm4LzBz
	e9jf1H1sXIEhwp4eoASdAX1nE+b48DO0zLek3mxGAk7D3ngghmImKBayYnGNFzowa4K77tNyNuN
	NIMB9RpD+F8RYfBcXI4IxZUpVoNORMzd/h0OXmTC6EohPl/8Yw/57VPM7ikRUmETpSaRDnx4D5u
	SgTGfd9gQvjgfTOCbnv5vgUVH5w6iZNpNMdV48Lw2zrZzt8X1FyfRghmuwMAw9gEQp5z2Bx0iKu
	ozWjvL0vccB6jkNiZvtG+OFJhgPViTWbJtY8gCyXqn4Qb2PND9/eQNCV5LSI+Ofb7MqtJJX5NZa
	/1Oz9O1o0FSHk6+c/F3fkZ/zvqoDN97urzOZq6lCLvXzrACrtRAMEfiRIvf9Q6CqpeUk2xRCWFJ
	LvhC6+hNSRez8RFp4lde3xEcrQ0Da0EEHIzyo9Iby2ixFW0ofw82L2cG/ihfXsO4S0pxgQo5bS9
	XbLgp9XXcx8g432kH3N/k3VA1tstZPRqznoklcPWGMe5gi0c+Ahrw0uwaHjqAxh3iWloO7d
X-Received: by 2002:a05:6512:608c:b0:5c3:2506:4c1 with SMTP id
 2adb3069b0e04-5c37b31a6c3mr391925e87.4.1796294999172; Thu, 03 Dec 2026
 02:49:59 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
In-Reply-To: <20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 11:49:47 +0100
X-Gm-Features: Aa3M54qnDIKihrkskEsusZ2RfDZ72DBIpBwWyUq8zh-RlELQG6taddMopIpNzM0
Message-ID: <CANiq72=+Y02RQXgxSSm2T_TqHYdE7r=TWVnhbxQgTY5GLsk73A@mail.gmail.com>
Subject: Re: [PATCH v3] rust: bindgen: Preserve sched_statistics alignment
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Carlos Llamas <cmllamas@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Jules Mercier <jules@les-mercier.fr>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 5:43=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
> From: Peder Bergan <peder.bergan@gmail.com>
>
> With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
> still cache-line aligned. Bindgen omits the alignment of the empty
> type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
> fields, so fields following stats can be misplaced in the generated
> task_struct. On the reported arm64 build, Rust Binder reads the wrong
> pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.
>
> Make sched_statistics opaque so bindgen uses the C size and alignment.
> Rust has no callers that access the fields of this type.
>
> Reported-by: Jules Mercier <jules@les-mercier.fr>
> Closes: https://github.com/Rust-for-Linux/linux/issues/1269
> Link: https://github.com/rust-lang/rust-bindgen/issues/3549
> Tested-by: Jules Mercier <jules@les-mercier.fr>
> Cc: stable@vger.kernel.org # 6.12.x
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>

Applied (it has been a couple days in -next) to `rust-fixes` -- thanks ever=
yone!

Cheers,
Miguel
