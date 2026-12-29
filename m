Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798516206;
	b=vEtdb1QZ2GSLW/DfweCGVnbRoEnLdqnPPp2SCL2eBBXS+u64frIRZu2a5SJS+4Y3WWpF
	 INI+AO1Ji768MRCSRpHE8PHVEKCgalqmZLUmVFBx4pO+aoW4lfRRQvjU/xsHd1J+dthrj
	 TcaXntFv3NA3iQTmnXK+GoiBJMM9BMcubeZr6jCd5J4ybuJi2PHS/MaWb5NYWRr/XCc8d
	 BWqHTL7czvC6n6YN7SIo6LHPCAX0J7xMPkw2lIUhs2MgQbjTHgPe9L8xhIcmS+s+NO66L
	 6ZZMaKwe61WEWC84WPOdX8SjvRkQ/oR7UMddLZYm/3UW2CQRBfC0+DnKRvwF4tbFEqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hnpW0jwHNOaWVQyDYvki4Slx90gwOwNVr7H+iNuHKhs=;
	b=j5gpXGgvRuT7x6qEMFM0edkDcWeCOFUGDkomLSdAsflBKuFFOsqG8arwgy09Iy+XovNM
	 dAu2OpFhp0iVMaAUN5kqJlAwX3qxxX4CftgOu5yb9ke9dpRUiQt0AVdgOlTiuUSd7qnjX
	 xVq2bmOnZsTZFbVlVUFJV8uM13d/bqx+s+/4PnDStHHKv5gyUNWNTJGY7GdkFMszscF/9
	 MAZG4lRRNEOYyVq5uYUfrE8GcX1494l1oJ4/8lYXo/K/XWj2WBS1Ic9Gz4+8DK9Xea+yE
	 Q+DnnjRqrJGctr0oFHsviTvoeJCW7ovGAPrfQktvA8DdwLxZNvCwCKZhd2KdHcgWQvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bn8RBHS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3C3606A31F
	for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 03:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bn8RBHS3
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c284ad1540so8104971fa.1
        for <rust-for-linux@vger.kernel.org>; Mon, 28 Dec 2026 19:50:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516204; cv=none;
        d=google.com; s=arc-20260327;
        b=kq2nZbrCTzIvY0zRYwP8kJ72prxEPqZfwP5AGSMgGCo2IvMk9rUCMzc3G6iJuM44//
         GeA6/Eeg3mDvX1Ua0Gj2wS/VHCaEFR2d4rCMXUCGW+InoeYsgIfL63/0rnd6YsuRsp9V
         XHu5K1boW7XewkAkw82zISHHd1gH0XtEbZImDB7iZtIXZOPGdKUylT/hIQuc+nxvPWBB
         JOoDPPtIIB3vGev3fRu47u8Oy4LQxVTs++ymygzITXJFZJ0b0c5Xip8h28nk8ZN0+UkC
         GT+ufLBBYhx33p4nwyfWt9uGUkfnK54WN5AvfHaTxp1rTSRxHPcfnpC/IY97PD0ntJkZ
         m/Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hnpW0jwHNOaWVQyDYvki4Slx90gwOwNVr7H+iNuHKhs=;
        fh=oCjft27y3422AqU2qF3BrrmVREp9KXNj7tBaPbxo5Fw=;
        b=WKH1DQHbCuNUnlHLIxNWg6V8nvvm3UEcORgRq7aMtQZym4rttb8lWIyMrABXp/kgN/
         DYf1JjKSC5BTiguymrJYU9CFUYST/pmIdya7gKD54Oz9urLW6mJsh3vEqHAmDy7VMRjs
         atN0CkMHk57JCbAlSBdpLGApoTiG89djVHQdZ8u1lcSgUG49lo8Egm7wKt9B6dRWIO8E
         dSr1EeWqSBRtmeERGMroP8ZCc970DDZxhrWnrMBZLi8R0CfQcQrwFRUW61lkjza+haM4
         kttHTGlgkcpV4zsluBPUlJIUha+Q2N0P0xlVy6bMWrYP8vi9b8v/HWeHGGhiFoMJGIeG
         SpSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516204; x=1799121004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hnpW0jwHNOaWVQyDYvki4Slx90gwOwNVr7H+iNuHKhs=;
        b=bn8RBHS3LPeRRjiBnOkpiRvYnnF2Ou+LeIoLIWlkCg+PgPqDEvn9n4Rey5iEjEEY/n
         1Ay2X2Es0jaHM1TllrzZwQjlmGZOA18QTUv6v7YAOpeoPWg34g3JKrn09mfTD5LsoTrF
         /xH/x+aqA7jNTdYFSh0C3QIxLcfdN+jjVKWApd2kQ+/JMeawNomTvJLDcvhJnjcudmii
         YnHAcabyKvYYaDJ5tJCmMj0rqBdipmQgi6fx0hYVgQyrgZCz8vl4tlmn0g8s+mwFrb8J
         y1ZxB5mBqpa7Q0HnC94kBENtiJTmVltCtnsZ2yGmAVlyWTXLTS88DeKDU+ZQD7uMlfKq
         5lNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516204; x=1799121004;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hnpW0jwHNOaWVQyDYvki4Slx90gwOwNVr7H+iNuHKhs=;
        b=PeiiEMO8RlxBmvrwDI0tSV9COmnmYJlBTjJXDQxgTs4suh5FOrJFQ2T3K3hbP1Gn+I
         M6HoIPraPCk2mxfZpD6gmFQM8X72XVrdw+i0U7vE2GgZtZYQxhp2kajHtKq0fVmtcpyg
         2WJPY1GmYZAL19Tdm4qhHxVhJkmNyY9rioJ5MUuZZkD7PhO0ehCcInBzPD/VYFYXK/vu
         WRjkfW2LeCE4ov01d5eaAVgSnWe+HEE4DyNVQMZbnBsLywJ8H66D5eocu9FDYhaG8sFa
         Bi9IweYZbMhtcJz7wWYmmyAy3N/ssKOyFRkw1xPx4uz2wwyD+CgcwP8xw7e/ESwnWwjq
         2Nww==
X-Forwarded-Encrypted: i=1; AL+hErF7efWAG+0Q9VV5B/UDDkrG0OShmmer9kJwYgwt76Cf/QLvXfwZgROXFFSlaPLPPrwOKFbQQUUwAf4ABoqgtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGrmRHfSlnZ+yAuAotn6bzm6TFN/9MEeW+SnknL0SFwM4YwncYt
	xbbDDDLmw8WvRZmk+PqHSIaZ38omVF/hh3dAzPtQMOVvVl6n2cA0xXh99xLxW4b1jQY7uf3ID+O
	k+WOKyhf5jPtkcjKOVaDq3Eajg7em+Lc=
X-Gm-Gg: AZFdTZecFV6QkAtnr3FbWzTXtue32mdvPrCGsCdpzgy1wnDLoFCGhsVvDUjs0tHjdi9
	WuqLZm0uiO+wUk20aqZGgn4iRX/p7C3RAuIUGlDL32DREqfyzYFs5OSqc8Fo8UndpxzWlr2E15H
	NHdzvC9Z3NzSn1q3xqyQefmn5Y7g+VbM00KyjvB2KJA2B+MPMRPPAAoP8JNMVWU+ZVeRmdehd02
	9ybMzLkcKgoWgdeqsh9B4rPBDyio53rD/zMyRU2HRWfAT5xlau5YQhbckuyhPmwYNBMOl26v8WF
	Vz4ke9HgcFcyxpLcQWvbJX+NifQG96Kup7shKPMf8+9shbtj4iFTFgAriv4jKxFTN8wNshzChkV
	NvlbTChj84rw+WG8521ohuxITG3QSkGXNIssCyhg9lojXjc/4UUyMQb/8CRo/PRvzrOtulY7enS
	e1LGnGrnt0N5G/VijjwFo/TIS/O3RSIvq5DTveq7WjSxLxY1/m0/cwhGK/uH50C+h5/8yYfa18z
	bHd0I8rBIWHwoqCQ5bI4TZwVlFm0j6T5mjGe2fuhfdknGrZigNaF2f3/YGfpyB3bcgj7pEk1VUH
	vuFGz3zKSzChW6nA
X-Received: by 2002:a05:6512:1582:b0:5c5:671f:53eb with SMTP id
 2adb3069b0e04-5c5a33d1e76mr5099793e87.0.1798516203655; Mon, 28 Dec 2026
 19:50:03 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228195515.75956-1-alessiomaroni0@gmail.com>
In-Reply-To: <20261228195515.75956-1-alessiomaroni0@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 29 Dec 2026 04:49:52 +0100
X-Gm-Features: Aa3M54oJPIftGxTbPg13EXJ8j51wV1jvzrzWUOx1s1xMhVWk7TWvSgseomGwvPs
Message-ID: <CANiq72nzP-Yd7amAqzt_HBEizQOtJ=1yLW8TN8UTbD-GydJNwQ@mail.gmail.com>
Subject: Re: [PATCH] rust: pin-init: internal: fix MSRV version in extract_if FIXME
To: Alessio Maroni <alessiomaroni0@gmail.com>
Cc: Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>, Miguel Ojeda <ojeda@kernel.org>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 8:55=E2=80=AFPM Alessio Maroni <alessiomaroni0@gmai=
l.com> wrote:
>
> Vec::extract_if was stabilized in Rust 1.87.0, not 1.85.0. Update the
> FIXME comment accordingly.

It is likely referring to the first version where the feature (even if
unstable) was available as later stabilized.

Cheers,
Miguel
