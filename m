Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256406;
	b=I5SosFoZ1JtxGIhf36MbmlR+WagF1fVAE5lPZLb2sDXNEtu6VK6NnBOawbrkgm0D1gtI
	 shN1fJeZOGZDuHhEY/LOakyxwEI1S3cb9Eejd3q7sA18f/v9wU6Sw8ShCuf6WTMGZ/K2z
	 4li5zHgX9oAXWRr37C0TvYzmwzpCQ3y3HZvGfYv6N9RSqqWuSP3BvP4m80CooRCq5jd1L
	 g+9IxJmkIKijcBAT+CdAvybcBEsIhQAB4wzLL2zi31aTtZU88Ea//BSDCgPIBsf6o2Se/
	 ccicVtuL7Bc6Pyl/h8H9KwRXqU6Ypmf+b8sXMkeYyZSEieHhrnigPIkFnlWG/A/4opw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
	b=O1CEUhk/fb7zD2KHCkEIXdNOI5m/GuVFInsSZpfr3u9/Q3ZSL5STj3ITdjndyCdnFju+
	 cOwEEfw+KwYbXE6/Z+oZNJw2a1uhhEEk2GpJ+afJKrBQiG3dSSB7ijAz6lJUsdLD3Io5s
	 Uz4l+MvbPTwQwZrjJ1aHajn9epZfyCRYIX2JMoMSy0wqKE0oyTyw63POORPNCrbrMU/ML
	 h9XOMLXbEYX86gmG8eF2mpCmjmvgPyNh0c1hoZjYOnKw6fnzgVZIqr3IF2/P4QhboQoue
	 DGSb9A9OQc01CIM/V2PyNuOrK0QKSSBP5vASlMZghP3pzngQK2BKxBD0+fGB431b/VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNG5XAru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1189606A32D
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 13:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1189606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNG5XAru
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso2918211fa.2
        for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 05:53:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256404; cv=none;
        d=google.com; s=arc-20260327;
        b=Gb19DkxWmacalc3u3AajUOhNcXiPj4DMTCCNadeWFkKHwM9VS4oLC725ESNCDf3KNY
         oiwhwLVvWy7PeSsSxhBHOvEA56MFXOQoxY6xXao8tuOTXlNro3EV9FuFSJpE4in3dHHv
         UBjJ1ylt5qWHcgN7pK4U+x63q400/4dyUtGKXyet7+Ggdc3ymC9Enmdw+XCcKBIw57aY
         cwHkGB16A12fL07L5r/n4ORPC+Dwt8dLcovd6iDThYdISumlV6/lDRvI5g4rE+hWm9aY
         aP6c8nIpLQepS0sUiyRwPtFPxeEUgHlkn2nvuIf0AOIWRF4BSYcRYW5Yn/Ov+P/dfyyT
         Mbww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        fh=4ZfzW6ui36TddEg8HC+rKEfpdPipagqBTlu8Wc1+lRE=;
        b=TYVrQPuY2eNQDm8zc/+XaISK6NBrrjm+NBVQQtoExlfATXAU4VaJ7RBs8r/HiJ1yjK
         BkKGn2tkJnmDqSXoCOIw5KKLWOemaHbWB6uTQtohwx1OSHN8gxFUXVKGMJmw8uk3KeEl
         ZpAml8cHP712A3FVcAzjY4xOLMBWNyQATmsCDvmUcFOh2Hcju/kbRFU6UraI9OVQZl5V
         4XzDyLp472Vvechr5UBYdSeWHN//K2jn7nQ/OF6mG9wgi7Uw2WY4wCKHLCWCk5sFGQiE
         ZqWR7OfqjGSF+ybZ5wal33R6qUmJlISbTSGQXcQMlEAzV4FRbkR96oA6LkxnTs9C4fVD
         u1EA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256404; x=1797861204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=nNG5XAruJz8tP3nVlZ1iaDIO/u1HD/IGcUtgboXCqtoCJhnxzGErW93UpwuofEDZp8
         WUSMndZMKy+1T1keClbZvPciRn6wdnxBHUqGt85TqqcbVRrHf1XqmPos5Dxx7uSP6fSo
         XNpAACw8rDJ9SrXK4X9oLDIvk72xOY2P5juSMPGKE4LqVsNlpzEIhJLWQg1Z8Rz6v9EM
         q+dr+khp2ZS7vBwtz9B5YErOpXaJr6xaO5gXuVkNjan8wzEpTh2qwQd3vKQlLObd8WVQ
         KYQ5hE3ncdlftCzYfzTqQObyipJlRcUA5w38Ma3br2b5Z8gZ0sqPPEPYA9iGO+QuZSgN
         VUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256404; x=1797861204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itLwFLq1m72csJZS5/mQVo8Qf9EVkPVlYWubt9Jl4DU=;
        b=QTRZz7PI3mzkjXXkRQ7S2XPNhfUVbuEFOqLbaUoHrC4M/U1wnYE9qUe5eYHj8cVqHV
         c9WFVd+cwe3+vjDhl2ajiPN0Y9YAAfmhGi3tKAxLivuuQb8BoLtbasMhrxCmghW4/gO+
         lPXCN6DnxWcOdJshAcuFHbD2bJU2i0dEkdUmLU5XKOPEHzy/1V3XhrKoZPIax6wUMfCV
         C6tzzelS9/zUilwFaBQlNGBHJxZDmiND1XVUNMdo5/E73y1cUE+v6UdNx+0bEp/G8W+0
         GNVmWUgVgaHKcMvJRlz3YUyzbni17oaXcHCQFGBwmnlgTeGKgPAY8TR8jrkMUkGuMr50
         GvHw==
X-Forwarded-Encrypted: i=1; AL+hErHWsyyF1Kmv9KVv5Aw9dPCAhH8bWEhL+1s4xEcV8sGVElKQKqZMNIR7C5lVKMEoU5bjs7+oYYDi41q/lL1k5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGM9LKmJnCLJTRBVo7Lt4FNFz2Iq6/HwwBQCqTPcNm4X7DS1zMV
	2EWQVL+cPH8rs5M/EeXilS3p1KS0puj8mqIPsMSzbDovm5hoWKnmgT2hhJ7OmyrQ2QX40RYIhuo
	oK0eL1IiGhRnMeWD4GK2eNpZ3lhlr3VY=
X-Gm-Gg: AZFdTZcMeTme/Z5kD5PR3HO7D51zzyy1ODQN1SMuHXN4rGBULuVcQsbJf8dqMHN63w5
	z9C48eP4OS/+Gv+THtdkY2M6WrIBPF1MNTnoc+mVUVGJiDBnxV9SnQhLU/IMyMdwGkZ2FIbeYr3
	VbSpiy2kPVuBqe1+YN1t8usUd64ndoKnzCGVFhx1T3ByXD/BnyFOBJKRzQL/EQecUZehpD/WgK3
	aThBu+nNCSt6SdGCz5MLk5Y+vUhZV2F28KxOG8fmkuru2CjslpgAQDlD04LxDCS2NVTkqHxhvYq
	iUrtYeZetQdLQOvHvBq3+wHAq/HsKikTpeMafYeO1kenEiDYp3mFJnAr3votb2jKOgkPMmm/06o
	Q7TFpoYiAi52d01Pskfr4RNTs+xaWav4S55YZRqUl0YHkpgB39z4Ct27tq1vRrii65zJvbafadL
	Xn5mMHOwguuSodGcr0ltV2f4VJ7FoqhPhDa+DOqA4Lb7BA4S2gkZqMXQ3/8NEOMTPWsQxBypJAq
	syr1JVU5GkSDkgyiu+lUzGnZVutHO7qKIVGiYdacefEoyiZmDsraXHM83OXAktKTPfOJyMQ
X-Received: by 2002:a05:6512:61d1:10b0:5c5:1bdc:eb52 with SMTP id
 2adb3069b0e04-5c51bdcec2emr1106648e87.2.1797256403621; Mon, 14 Dec 2026
 05:53:23 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214021223.716905-1-tomo@flapping.org> <CANiq72kK9jwN1CO9He08znuXbSPJcK7h5G4RM9=Y9wijcBF0AA@mail.gmail.com>
 <20261214.224608.1872085532016545707.tomo@flapping.org>
In-Reply-To: <20261214.224608.1872085532016545707.tomo@flapping.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:53:12 +0100
X-Gm-Features: Aa3M54qZvNlKwbn0wGFVwtBqCx2g4QAe7MWHV5DBcaP9-2x1vhMLYmm_GWz87C8
Message-ID: <CANiq72n_na7naaKEzyfLc_+hxMebD+oDtLCYneZ2_kyY5nJv6Q@mail.gmail.com>
Subject: Re: [PATCH v4] rust: core_builtins: Implement __aeabi_uldivmod() for arm
To: FUJITA Tomonori <tomo@flapping.org>
Cc: linux@armlinux.org.uk, ardb@kernel.org, chrisi.schrefl@gmail.com, 
	ojeda@kernel.org, a.hindborg@kernel.org, acourbot@nvidia.com, 
	aliceryhl@google.com, arnd@arndb.de, bjorn3_gh@protonmail.com, 
	boqun@kernel.org, dakr@kernel.org, daniel.almeida@collabora.com, 
	gary@garyguo.net, guptarud@gmail.com, julianbraha@gmail.com, 
	lossin@kernel.org, nathan@kernel.org, nsc@kernel.org, tamird@kernel.org, 
	tmgross@umich.edu, work@onurozkan.dev, linux-kbuild@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, fujita.tomonori@gmail.com, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:46=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> Right. With recent Rust versions, core does not call
> __aeabi_uldivmod() to print an integer with `{}`. If you want a test
> with `{:.3e}`, I can send a patch.

No rush, of course, i.e. we get it covered at the moment one way or
another. If it was the other way around (old versions instead of new
ones) we wouldn't care, I guess.

Thanks!

Cheers,
Miguel
