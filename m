Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703744;
	b=DjqyGDf8+4NXIQeqRuyeRkGU3X012R1S8lTKIJz/UEpBi7cjZ56qTRB+tOZ+oLuohrLM
	 gPBV/2pG/x7X1r51Hl/y+0DnQIyCsHnzj12ATcTnJSKiAhTLgE8R4lgICl7bzduC+CFWH
	 DuZof0Q6nrTlwi9nFJAuzbcaNNYE9w8qnyR3B4uoCqSmoofV0EqP035km7lnAWscvfUP0
	 Y+BufJxcKjXY+lsVtW8oeBiOuNJ6Oo2VpPMmk3GOd6BzjkWC5GC45E+N68lYiVQ+NHJA4
	 Yj7YKZ60K6zjjAK53F8M++B/p4nlEK79n4M4t+chwA6q6AsKQ/O2gu69pJbZDN6evZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
	b=DwbCdSaWEBVM0cNhAhqw98HBVZMkKmexDd9Bu+IC8DgYKcEnDPqNs+zt8D3JiG7W3qG6
	 deecOumjO/HtHN7XR2/gDsgNxd6bDM5XdAmceVQvE+hRSVuSP/4Rh+SZn5gcfseU0D4Kr
	 R/flwqHpq2RJgvFHrbtfVjcnGr3oWMXhayMCLQ7DniAu35v97b1vl5+xMjf1GjY7Mladu
	 rlCRknyJNifouBhjMNASgZ9VldEyPSDM7L7Z2ezI/7tP2bVP/XoRWLu82nHsCjpTNFIiw
	 gzEiWkVLQW37iMeNQ1sRyq/Fm0YGXewvZDNiKXSeYpTYqjbaRc9hfgHr+JogX0jqAnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcpEvYOg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073C9606A332
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 18:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073C9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcpEvYOg
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1958514e87.3
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 10:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797703742; cv=none;
        d=google.com; s=arc-20260327;
        b=lVcvWw7kcWWI7QvPYLmcyPolzvMBJOfCLwDLNh80ciGnw2jnmxlsx2cqjEWCTMf462
         wgOwEAvzO5iLL7gQkVPmz7zTA8aHAWFhuEONHImdhjQHcI44syMstSuOGjGNPNRHmdMj
         XZ9SkuUDi2wPwrqKRZz2ISB0XCyWsBNYemt/YUeHklZpgs4Pd9u2LuTMpsiDGBcBSjwL
         s8EsckyvepXgG4pDo8Ls8swFTB0xZJmfhR/cMybCucTthwprAj8vmwYF9V+rBt7KWTiz
         hnActnQ9R9wtwgzDVSB3D9otENiJ1SM3asF4F/++U6Y95VkLCQz3IHw8cc53E5NdOo7i
         UXFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        fh=/PWzhkj36jDKulQ1GkPCSow8vDbSeDjbe/5ApSKv2VQ=;
        b=cpIW6oZfy0+WFpv/Ln0CiOjcminnFvxYvxLbutKnFbCD866JG59/vj6L/2QCHyr/0V
         T3DKP2NZeGwvfycvjWSjwH7WH1fhPWjze284hAXFCHrjFdk3LAtU8oPabYVLx9/v85z1
         GlYZStrQLjp+PnQt7P4f5PKoQZ2G/J2vvNM5zjczTmYDWPot+0G/ZY+EvmRI+WB2OFwr
         8QAouFEpXS/kM0XWyU64f/HxtfLzYLGHPIwKSCFO+6ZncRCGqBJThp4zchgTSid5Zeyv
         iu+F/Io/5fZo/7jAl1UcHyqj4AV0CSbGwQDiuHghLt2onnpkDnIgYdxgGm4pnjg+/5hc
         7Giw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797703742; x=1798308542; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        b=LcpEvYOgyn3mzoFtyNjH8O5cS4XLcIx0KjRA6S14vONwns0I2O7rnoPOTHocNj2zbI
         AFl+Ad+fsk4NNZQkmJJe5vhDcc5DywF9ZcNeK9Nv1RYtGGSb8gofLYLCO2m0uyR90cpU
         2Nx0ceBXXJ29aQHVlT7fz2YK9bLeQ1a3W9SSqSGimsSrzMiuR5EwgMmWHAhDVaAaevHm
         RyQQ/SA6GvaNWCVJn/KMH0x21ryKgbMiPcuhsA58e/wGECdTNlMTY1c6eSC9cFmDIUkJ
         Q+Wj+bgnLr4IjrVOecTVuyTXi7C1D93qFuGnAbKn7rqe+Z185m6NGPBQ8ZL0JCzq6aQO
         6uqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703742; x=1798308542;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=viI2rQJG5zFvZDtOBL639GFIKtq1ogmgKzYm95hVmP0=;
        b=LzJauSaTHaD8DJdMFjWLN2+gGBstIi9USBvRd2rIeDnQt7XWhRDw8c10poEruyIpTO
         Pp45x8s575tmz7NJRmuUHqoPBPAujEtVUb/oSiUoQyo/YFydR01ukywm7jGjQYjFyby7
         s9jJsIKdp3BCkUMCRGaMMdvIroaAnWRWRRP28Bii0o49wnhxIOavEnLvzRJnV23UnYUL
         MbPRW3BYjkXuysNzsETDe73qup9ZoQUBtrCrclqy+/T4+PcxIDWqGFVPulHPwDugc4iR
         ich5/p2GTsg6OD/AczHcyNFAWKiioeRBlZQ+uMaq9XxTLaIqwauPOUYMuezLEPJeHLdW
         oJGw==
X-Forwarded-Encrypted: i=1; AL+hErGr/EtwXuceNk2PwJRLmrNgtmDK5M0IgvClfeVnCwfxpcAW1KKN7bZAE20btzwO4WCUfW8gbA14slGrzCW4fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTQpVUWLEi7RU+tdYV0JvVG/s5r1RG+6kwPGDKcm8+O2ZTt/Iv
	IYDUvcQvNHFSKAvWS6IiA8xWcd4BzcEGUYjxNYUxujr9FqLYoX0ULxDn2vjhqN/MTirKc0gGQmI
	ViK24rPHeP1L1bPsf76g3Wb5vPWrOUE4=
X-Gm-Gg: AZFdTZfADpUWcRHq/J9Qet73wj+ssRk0YlgfPDUchX9n66aP99C/KNheh1pbBJwMj8B
	AU6jlMH3K8MC4X7TGBDLx7z2/RT6Ll7zpwcMmll6taZ9thAHOyWbNXxLNHDi+K6Rlcl5i1xWP2/
	RkC7tPI2dCVAvY9C42PewOS4rspDP3rtO2VCHoTRvEBUqUCcAM7jVvcQJwkxFqsxLbpvnjehn6m
	FvNvYg1PdrmwA2KKHh+3Kw9R0Bj1RdPuzXxCn81R4sIlfehLbwxXS7mme6abbLXKtKewHNOeS26
	EkVb+ABNjs88gutUBLJlePcJfPZgERIdEUpoROqHL6XmMUdnab7E2IrfLFIzZ/+C2E3xnPMTODC
	D4OKFhSNTtXn2P3jxFEAn7CnhzeEoFfAvPOH825SgYTSUnPE3/0LiwOUWlNZZPOkaztXFfiUupT
	C7v19/mGRUZCJG
X-Received: by 2002:a05:6512:5c5:b0:5c5:5670:3258 with SMTP id
 2adb3069b0e04-5c580abeed8mr339536e87.55.1797703741834; Sat, 19 Dec 2026
 10:09:01 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Sat, 19 Dec 2026 13:08:50 -0500
X-Gm-Features: Aa3M54px4HbSdT4kVP8sVe5ZuDDMG3-BysLPEaiJxMcYFvveTm4HwridH_gnmmU
Message-ID: <CAESH5odB_YXo5wsY5b94=nXVyUk6R4xtSSaN-_xpZauMTPPs2g@mail.gmail.com>
Subject: [BUG] rust: dma: Attrs::not can reintroduce DMA_ATTR_NO_KERNEL_MAPPING
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Commit 18fb5f1f0289 ("rust: dma: remove DMA_ATTR_NO_KERNEL_MAPPING
from public attrs") [1] removed this attribute from the public
constants, but Attrs::not() can still create an Attrs value
containing it.

On v7.2 (8d3ae59288f1), I reproduced corruption of struct page
metadata through safe Rust using CoherentBox.

On v7.4-rc7 (0c2bc7e77f8a), the same allocation returns ENOMEM due
to the checks introduced by commit b5ef0dd28e11 ("dma-direct: use
__DMA_ATTR_ALLOC_CC_SHARED in alloc/free paths") [2], but the
underlying issue remains.

Would it be preferable to explicitly exclude this attribute from the result
of Attrs::not(), or to restrict the result to publicly exposed attributes?

[1] https://lore.kernel.org/r/20260321172749.592387-1-dakr@kernel.org
[2] https://lore.kernel.org/r/20260717180442.110954-11-aneesh.kumar@kernel.org

Best,
Georgios
