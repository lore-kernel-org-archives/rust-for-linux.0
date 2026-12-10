Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882258;
	b=VIe8H000hiHRN/WRRMc/jGkiz6we1zStJf442IKO+QgJ/SRgNRLwQNAfVECRV6kKRAmO
	 MXt6bErLrIkaY2FfYSsF95ZOqGAcMZ/uiy9Kk5r16ABnkGG6KN+/dOQQrJqbUO2WkHAPy
	 VvIXdsx0dhB6bBHI/wF2fNSJcdAPrDNf8M3puLZtrJODveHmb+QXAodCqPihDOqvvg6Jt
	 GSt1NVWR4zWUoLLZbAFMbALr+v8iYhHp0svC54uVi7PFeUuCOI3BXonq64WALtvhskxSD
	 VNUDCm37JQaXfCos8bi5WF4sR00NSwM9UvIZ+u2PbZdTCG/zzCBje7zAZvN60qwE1lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
	b=sybnLo7HtJxl1V0uC0t1i7blQKCdtRfOgyKbQzE4XdTQGXMLwkVRiD/6Z4whhI7E9o9O
	 V7rlCRvrT6U2yuiuROMm03MxwLrQHj49EcbeqSeMziFiRK04QmgoIC88vzkVZFmCZF4Su
	 BjOH/+6eX/cuYwOSt7S7eGHoKH7PHmNnHczX1VenqWfZrR6rXxi0OBHO+sJNGSEu1tjoI
	 VyIEcmzy7rzzJsrYusEk08qGuXeJugLVb5XLQvr7UWxPcjQvPI8TD7y/ZRcU44x8oEnQu
	 ZLW6daLPMyS8JR62vPd8mVKUFys+NpKs0bHHZu7+8les3wxQtDe4GQ6+8F7HWGUfvJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sN/s4eSt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BB6606A31D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 05:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sN/s4eSt
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-571888655f1so94370b6e.0
        for <rust-for-linux@vger.kernel.org>; Wed, 09 Dec 2026 21:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882257; cv=none;
        d=google.com; s=arc-20260327;
        b=QB4ym/5IPvKm1PtwGzaOaGM/QYuxuegLnilMXcmwo8mICqfaL+Wl5lwhXdeXOVVgtW
         k6BfVUyYCdDu5sYrOUcl5NQ8Sl1y/j593VNZ9i/vuAxsMKUI+6GuMPttn3KdPC3zcdQ2
         UPJcunF0ZCANWRQW3VtwKDqm5o+771Nmt/njL3ZcjmgLvygvTKeqzyyVwT82YUZsLPQj
         2rCPEE/BfiWXkm+BtprmdxUYbrhhcUtGSzKrZ9WH9bFCWjqKJQxfU3d2pSYtpHhAstVI
         f1aW1VUBFqREvl8KiQKbEkRx+98NlYmxtEmA7e75ZRrH/mTW2eQC21R5v25pX6NOZLID
         ZD1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        fh=E68/Qeh2oWPDvq6AyYfAoezdR+auoy/RYlLbOFa6uoU=;
        b=Ymwe6LMb+ZsJBRfImMdWUI3I2hKSzsGzs52WFvUQhqMZtb9tGBJx6DkZRkyuUV254I
         huQo8S+pjTsMO0IcPrszILvuRuJixzpIbj44B6G9NAm4eN9W2t6CVarWuR8JVjnZrF77
         VFftA8cOUrpsFC6o7XngX0cR+EInzDMsIjDskoe1wv8MRMV8DGEuCtPpCvU9mbcut3qM
         dBy34V66TT8wQdfLcv+01AQ/wF4Y/tZXC99vF9IXozKfMkkctB96zWDBTVK4GMdUG63N
         gTkJsWCt04WLZYwz2VFNVK8j0pRuhzhixRRVvAJqHZmb2WigD4I0eCsZKy8xAmqITtqh
         TelQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882257; x=1797487057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=sN/s4eSt6E0VJ4CG8eyriFdSckxGNuY4TZ3QjYeSIXlA0N5Gu5waF2Z3dfF38Io8U6
         jhDHgTiCYfk9IvT7HUJ4sjRZtk/Wy1Dz9cf4zPrh9zQSR1ISBur+RaYGrL/rTA0o8RGC
         LYAz0TjU3q3yYaYElGPsyb3lRmUgzNsncthzfugsd6x8mrbdbqruEcfXoA8oA9sCHxMu
         HFhMYP+OQRirOZ9dE7sqTeMPgOUZNH4vrH9JkV5dl1FMnbRYnECDosyoHCIB9Mg7g83p
         6oIrXVWyjbDJTSc8NK8YpwAJK8rWr5K9N6Z5xpVtxDzhGgAwT8PyVgwZ7xtN6zrDkNGX
         uCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882257; x=1797487057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwE0Wo/XNV1TkE9HWIrPASGXwa6CjEZcUkcJwuY658Q=;
        b=AHvUMxJ50ArB0gSyjVOVoyB4diCgIzkwkRLwoHx1SmMIAH8qPftixftsDNiNWxbvVe
         GWNHjYk7JhYO0YcZAaI/0jxxRcvuoXaz3DHR22UbWS0c8TkGe2Nm0HDBDv2urlCn9MNI
         lDjgRnH/K3+PrGZTq1uGVgwpnsp38KJVLu4xIGWCNcRnUl1PgaZiqasKW1ucEwBYR+NO
         AjfdAnsv7jZ3eyB60aHAFJZpaJuEMGdYKxd8rIUZOSb2P1pEf2yXx4Keo5CYbeSwLWAN
         VJeFFGDh6b909Rz97pe+N0x20fToa0ci2ntazSPH+pP3gHFoFApRA8sIJLOmzg8fiD6h
         NOGw==
X-Forwarded-Encrypted: i=1; AL+hErHDBifg7U7d/e/iYWzpHmqmJwtJx/vctDbwCinw4bNn5XjCdmep2/RYTwUdeBsEGIK/EJ9BMo7gyunUJcP0tw==@vger.kernel.org
X-Gm-Message-State: APuU4Z93kEhPuZBX6hsg77CeLaMCb7N0BWHvkE+MRPp9MlzVJ5cWiujA
	pNzEuud4A8fiRsfdYql8ENbLjgK//OhNdi3fGbgABWn9k93yoptX404zZaPuOEHpFgOJ4wS7jz8
	FjqJLQ9XlNM/QprYl8r/WvV4XbAfckmA=
X-Gm-Gg: AZFdTZdOellKVVn+JcTu77DifyamGkm/gRt4hVtXWQaW68BR1Q61vC7OE1rHDnrmT2t
	ZUC0mLLEqPnasxC3P11Lq4IKLMbNSVFF3AElqfBwvzJwbGKvrxFqjWjrHI//igPgbWEXltCKJBL
	08AK4MCuwjMY6JmPt66w0tM8sofEduCo2oNv9AYK+zbgAkSrwCKVfLlCED8lowDzsXg+uaVBHTd
	M2n7XDaOYVUDAL1x6tpLEAcfEGpe7HQ9js4Bb1vApAuTdHU5M0P7MAQqKiCqRi3g2laTe6hDCsX
	nv4+8RvdFOkQ/Ier4xc2Mw8wK+w6J/hEm3pmUoYH2f1tPz5KquBqGoC1aUt6qKPU1Y86uh9WspW
	MWQ5Vn7yL4rtPwtY34OxuFOqebx93n03QUJt34ntIQFbyt95cZGdwq3AuS6LY+XjPHcAvdShPij
	RoKAnvw/UVZriUfSshoesSsBAmwk3ydYGnPXPvaalZC/gf8O7xbHADHsOk
X-Received: by 2002:a05:6808:4f14:b0:56c:c450:7a6f with SMTP id
 5614622812f47-57f93d5f96cmr5056097b6e.21.1796882257398; Wed, 09 Dec 2026
 21:57:37 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-exp-phy-rs-maybelocked-v5-1-d4aca7b67e1f@gmail.com>
 <179683164663.3148.12229908057690348687@kernel.org> <20261210.143843.900962606479825664.tomo@flapping.org>
In-Reply-To: <20261210.143843.900962606479825664.tomo@flapping.org>
From: SeungJong Ha <engineer.jjhama@gmail.com>
Date: Thu, 10 Dec 2026 14:57:25 +0900
X-Gm-Features: Aa3M54phQDxeTXXESicaxEWUJzOIAgrDs2JFJZApBbheWQN73LWwjglJnljOuhI
Message-ID: <CAGAB667-Ww9JD-YBS9-e6Bdcoj6C81p_DjssVLgYQVJN=vN4OQ@mail.gmail.com>
Subject: Re: [PATCH net-next v5 1/2] rust: net: phy: take &self in methods
 that do not need phy_device->lock
To: FUJITA Tomonori <tomo@flapping.org>
Cc: netdev-bot+sashiko@kernel.org, fujita.tomonori@gmail.com, 
	tmgross@umich.edu, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, andrew@lunn.ch, hkallweit1@gmail.com, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:38=E2=80=AFPM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> > [Severity: High]
> > Is the MDIO bus lock really enough here for C45 registers?
>
> [...]
>
> > Could C45 access stay on &mut self, for example by keeping only the
> > C22 path available from a &Device? Or is there something that keeps
> > phydev->drv stable during match_phy_device() that I am missing?
>
> Right, I missed that C45 access uses phydev->drv. Let's change read()
> and write() back to &mut self. No in-tree Rust driver implements
> match_phy_device(), so nothing breaks.

Thanks. I'll fix it in v6.

The [medium] issue is already dicussed in v4 [1]. I'll skip it.
I'll also fix [low] comment issue and leave inlining out.

pw-bot: cr

Best regards,
SeungJong

[1] https://lore.kernel.org/all/CAGAB667-6_gX7_q13GvgmAZQGHNTqxxJ5_nWFLrpvA=
42ZfAzBg@mail.gmail.com/
