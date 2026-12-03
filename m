Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295978;
	b=jqjJ5kolhp9bC5mj6HQg7CtVzX6JkQDuqs2bQX9EkBAi/s+Y6xk7pyimjtb0aPgVJuPI
	 kzaW+xhi2zz+rKTWJBlGLIdtBlQAUvo5MV1NABq+7iHc6f4vNqNirleEuV9jLf6bFBTJO
	 RtdofmQpd+Mh3fLBp2Y4VFtbJHBXXLrFDL7dBS5qabYtAF3aGmfiG5E1yoBgVit2S9XBZ
	 A7tzFdGFX7q2IP/cpYrPlL/E3ihJ2ZSYvHm/MUNlsIQOR0KxsyTMq/5JxWBtdme1F8IoG
	 v3fiSs8KIwHq12iHiKQKaJyr/K8lwc+Fy7WOobYQ8Ab688wHLC9YRzvcvEppUfFyA1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
	b=qdTJqf4hI/pGPRrXHtI0KflNbqPcedVmAXkVZowIzYr/bcHG9nIPkz0U2JiLfPCsFFtZ
	 FIq27WGaOwMUKLJ9XQeqePEpLY4elv6W229We9lCSC/w1D+UQmdrOgV47fPBtnlk9ZL/W
	 1bAZsC4URuiqHvYAb0+PUZYH9HSEnk2LLyTjl1pJQ2PixIxrCeVSY9MjizczUzbd9Gnne
	 uiZrNLdnmC9L3ToeuguRQi/bLDY6N73SD21DstWC9C1bvWIdzY6L7VHhgkHwhjtCG/B2X
	 jAgyARblh/nUVylaAt9Cfs7qDBvbgTce4N84rFzMAf7PnE1WowSHWgyH2v+EIYR0gsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CQIg+/Cp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB979606A322
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 11:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB979606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQIg+/Cp
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c0f0e04628so1231592e87.1
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 03:06:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295976; cv=none;
        d=google.com; s=arc-20260327;
        b=E25uKoRyc9Ar+KBc1Luy+6X9EoNSjCfx1eCV4oveTolLMCqbVMWVaAxppCuWVKdUgI
         geRoCgcl1yKenqGK9PNGNwxMv1hp9Z4CWjLdOOcTIEUI/H2d0vFvd7jVB1xlxQ9M/2aw
         Ea3Dv1Z87bjdUmWPEJbTuXRQl+WdPIOfRsvkYTRL39zdADoshXm+/UtQihB3EPv++ykb
         TDJ3yJ/i3oTIyM6Tys4vT6x3d7Cb7T9vCGLbph1Yl/LX3Pr4x+PLgTxws0Ys3Ny9g5Au
         qgMSQfO5LfzgGnO2aBPeb4hSsDimRasrJSz5FAnQBtraAzW7Zbr5npALXBdtfY1uYhb5
         wylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        fh=v/UtC+erbvB0ebTR8asoJKRVIGZU+/t7X+UYSJyZ/Bo=;
        b=FkbeCzt5Ej08FL4lGruOqI2AjWM1W5EpUzWTjLTsg/I08ZFApbBhRV1lyNZHETvO/s
         r5L1y2EYQ1YFBA4KaqqoTGBGmNEqJH4D2Ww8sBshZLrVE9ejkp/pEemn+iD9ZRH8rzim
         gH1LOspc2PkxT32RE6hyGK9Ggu8A74LqLGdf1f6I3mJX+uPEHJ5dTmsUB8bxMFWbzV6e
         46eTltiucQkxsmRChHwMD/ioEC0w7Zmj+lPUPiI1ABbn5CInzRSS0wZ/DB3zO3iEXmzX
         YdXcpa9/A22gwbkhwWFKrVtJEEv/8T7UMeS9sYulA57im0wVV/6UdIzrBiymKAw1FU0p
         lXwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295976; x=1796900776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        b=CQIg+/Cp4yhlUxA2Im/A7MnYhVHhavFkYqbcGtR6qiWFCpaV7fYvgeB9lvfFZE5tCg
         RZ41GE45m5+8A1tQTn+Y6l8QLKRR9Y6fDXmHfBbnieY7qqLrbux5KKscW4dBVvLyFVg/
         brzZ3YQygku0XxGjOLSt+TaW5L+B4qGK7deyXi7NUSVaYgcuLXfer43fGyXowq1EhhAE
         YQdDaj7pF1hX9DQYWX+LKOmYz/+B+gWQMXODiNnyfEIEdutGnYQ0/56Ku7yV4OPppiZe
         hrP+KA/sJWcHeCx5IHvZQHSseCOiXG5tljY4mb9pWBSoj8zsVf8cIpo5GElVYmbsOmaD
         /9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295976; x=1796900776;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hidd3ANosZKeK38u6pC/l0ebn64BlIuzA5AOHLH/HaY=;
        b=iGMsiIgKxyKjh9sT1iIVKZlwYXks9bqeRyzTrgwVsjjocdg5yv6eaaqt2+ejz2q++P
         wjBDNKBF0a4bFO0fsAu52uoYcITNxzD46mQQbz15r3FmBK8WJbbwxteswvaj/vaygFUw
         3URvZw+BFB2a03mgX8anldPx9K68RTNX1afDYp5XHsU05up5axMz8kmWSBODbjDD0xbo
         NrHhLYffdkO0NhhqZefB/VxrsBe6r+/dNxN06nhLKUhIK5+zKPiN4Exxkc2/uL23JZ+V
         rHUnF2i2acp+Yqeg9YOBwtdjMHLBatSN3stGDowG3ma1DCi/OoiLIQrpZJBTEO38hOX4
         RuNw==
X-Forwarded-Encrypted: i=1; AL+hErGyvuNJ2xHcOmtcI5z6BQmW2NLlVgDNmiZuo0FSKzwpto3X4S59mBHeZ7+00Jloi8ro9m6q1fJ3YakPtN4BXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+sEnHvE5Y6ECSqw2O6NqAs3AfQA7dtzgMg6tjb3rzPhiRlUxA
	/B6owcviqUXK+rVIlgOzioZ+VW3C55/mMCTZn0JAvS20t/fAO5i6hRt50LYpf1+qIhWUS06sBZL
	ZLxaWkA/gJyIcwTWukoAIxfTqXU6TSPg=
X-Gm-Gg: AZFdTZeSbK52aKypmjk8MKsnuIArKvXt6MpBvrFWXLvvcfRfp+tk0HqWnkf3VIqwpHc
	ToXRw0yzmlx4hL/s5d3VogGuuWiA80pAZewp6CrsE9U3aAsJKEgh4WTtnTOFXBcJikCDSWjavES
	5ppecl+8QORYORBdXkxYuLwjhT+Xn00ciKhVfMSIhAkkyi4QR3WDP0M179zkUjR3FjMYGDgmEBZ
	F7G6bkRG3p4siDUCFy/gDLriltjotCB4pd+ME/6MLRIA2a/p/WxaXWtsyGFnc4Ezul9JV/ALhpm
	JhHN9ZfSLb/wztRGPbj+rFljK9RpZBq6UCyNbeGkOu2m8cx/Mdlf4fq8HMyq+k60cbzyx0jtBPU
	e8ZIZZ2c+/AtQGSbR7B1hE46zSb18GhirEEE9PibbpOO+7dH8eH9+1Io5+JAZALHOB1xYUhujDE
	nhk6Jw767gzFBxEhZtzVtrv82YJ5Z7zZH2LgRoktvt3kH0o7V6drGeHT+pAy16Hp0YTjOYFuvfU
	Nx0wQdrjfYEtMeuJ/UyPPj4M/SRRM5R3aNSGVt9EvpYvcMuNlvsRx8ZD9bBl1n+blI8byob
X-Received: by 2002:a05:6512:250c:b0:5bf:ce24:38c8 with SMTP id
 2adb3069b0e04-5c37b3453b7mr572173e87.4.1796295975947; Thu, 03 Dec 2026
 03:06:15 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130234307.750295-1-tomo@flapping.org>
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:06:04 +0100
X-Gm-Features: Aa3M54rbwOa4x3Ml9C06G9glun8_G-UYLvmsNde4sS7gReoP97RvQMXrtWB7-Ds
Message-ID: <CANiq72=pK2SLv3_TrZ99mskWMP3G=eKcoFs-dBq2TZDTpDd8Qw@mail.gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, lossin@kernel.org, rdunlap@infradead.org, 
	skhan@linuxfoundation.org, tamird@kernel.org, tmgross@umich.edu, 
	work@onurozkan.dev, linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:43=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-hos=
t-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
