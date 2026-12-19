Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697034;
	b=nORNLZHpfs1PO/t8wn9HBnSw2RyUO+qBVmXxuN+/AS9BWNDyPH4fOGQC/Wjo/KoX6l3v
	 Eo0xZZLDd8+aenWej2ljUF7OiMUpfgRJNKLBr3GaQDNud9yzfDJvXHd9Cto0UiW3ZTs+2
	 +sQLEJrBGB+OOKYGaXrNFLeJeY/ChJWK5ooWTVGGScOccqEHyNBP12PFk6V5aqiu8oSQ5
	 QjXYKcy6X7urTYNPfooOFORt6Wwhxpi5lvYMYRzgiGuXBVmCyoAyOcBiphNBgPeD71exI
	 aGjbvroJpnldy4a0qOlcUu6rVHmfNBYO5R3Df/T6iIWiM5kGkEOCHD8P+dqY5SJ6G8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
	b=OKhw5OiX3PPUPoUM/Eg0bWc7UXne14xhsy42S5nFm7ZRojRZxtZ0iAuNZ2aQfW+DJxuT
	 XCnUekOEGASvRL/KUiH+WKBCZ2tSNL1pbQkVfQX1ztrINEu1xOd5qfbN6uUpH9ciGQWqa
	 y6ve6tQTPXOHRPmzmexZ2AoCv0ikF88Bw+MUsDkqkTkSA3fD8zO9RA5goD4GBiawS/86k
	 lJFu7FIptXfWtHdHBuNQfah/9APtYnrc97/M2UHUK+eYxfFIUuu8dSliKXlfdZvZ59gP2
	 vsSnU7nUKPsPqOvjMI6EwVVwOh23DgU9BAYiZbXYnnsI+qKHUqieApbLti2F2LHDXSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16D9606A32F
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 16:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16D9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FuhlF16E
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b022afe9ecso2562231fa.3
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 08:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697032; cv=none;
        d=google.com; s=arc-20260327;
        b=Bg9iUJg5XHf6LuRslSapOAGZDnZEbaEYePMGsWlC1WfGBdEvpxpNUIY0uaiB7j8mrC
         bWmnjMujGeVfnZ5s8991w3/v6p9eInSaeypr04MPukX8KQOdqyl70CsodlW/DtUDYa1R
         0pqciCmiLFrPcClChAXIr8sYDMwkpO1loemYqjK+pEvDlbzyh2LQ1wdLlWCV22YzTS2S
         sM2m4Ln6vQ/1r8HGm8Q2OhjSeLKHta9fzXergdvPLjxQTxumMNLXgb6kwDkHSafAmYLe
         pQWZIa5aeib84V/eG39unbuNf3R7KH8HKDuCDcXNdoPGK3XcgjD2nWwSzgDPpNMP09YI
         pVrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        fh=gIkxtG+DkKOrOFy5g35DP2LVC58w7QoBhvLT6T/E60E=;
        b=RGflta5vtl+cwDz0VYX0N2rFRjMZ84V1feqP6qx3ObvW0ib0cNZnGwM+QlfeS+amzG
         F89dYG5hP7WhibxcvUvW2Y8r9HkIWTHn19SC8O6kDwZk2pPUOn4kOmMM2e4DEaIbO9EC
         M/q1MILQejdfOI7dIgxuQCKJmVT9DNBEmAYNlT7tur0VVGvxereAVghH/k7fszUu64bI
         1Ta3smnLgRJ3q+IRvsHfGQkwRuTSLs+dhDkui/SYxypcVSqli0j22CQtCOu1/RAo/goc
         zNdEvGmlkLkTmyMHDfARR7dBQ6t889KOXZsDL0zBqMNc4FevhO2SYwDK3Fzqvmx7s9n9
         2FkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697032; x=1798301832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=FuhlF16Ewezo0D9YLh7yIZ1o2oa5oNLtOLFsypse8bu+gJ84s/WeA8iqS0n3mTe3T/
         /I8bCGNWAodsiUWrRd7RynH3lqRTvRx1Nht6+MhX5AWieb7LhzmG4kRLfTk6rzQgXOgs
         7/j6joRLnviX+ewBvcSH1JzCt18y0bN3h9zmLa6YZWYcGKXBLt4s7P0cMLobN8rG5q0w
         ofIJA+zz/QofqfDNXI9dJB+8lRZcu90AwFh34q1UxBPQ776tDD8NpvoF/giLbxxlIU+z
         6YidYCZROL/kNx+FleiORXzk0ATcwvzu2b/flAya/L2w9BqSlXpVGoziQhM5URfYDZDc
         SjoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697032; x=1798301832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDZHqIpLOKm6j21GMxVUXAwAlfMidqItfxNlZ7ffaHM=;
        b=wcA96QV1QvNVG/PtiTlfDzHCJBtGjZE4pDX9usuxKmGFWkWIPvH7XVbgvQl02I1Ri/
         yhAE/k7YvlM5qRjgOtwjlVxqgCCBWT/1Kqtrrqs4DShCAJvyoS5e5dioCIkU8hoem2yN
         6dTPC4EZlC5VT/FCYRS+PzKeO4TMHRqAwPLB8lUPwdPVhXUGQswi9MuBY19KWDLHbaMa
         4pSw9+ztr16TVO3jVYAtEkjdgGG8HpUaolZF3f0uEHC0MCAZhHJAvoR9Cds0KOqhpHoL
         IQNjSD+bQQ/cHB851GW8AsWNkXakZ7k4mbIRD5ckd+XJUg+jjbLCRq8PdxDVsOSWHBxZ
         1riQ==
X-Forwarded-Encrypted: i=1; AL+hErGVyRvZfQHP/j2fuBt6IAJA+35cZhj2gl7smOM00JLNXVe3LH38a9XrsQ7+iV36LJ2zKTIsbbn8nbEe3248Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyV7pBy50el86e9YOaHkFZ+Jvglz1y/iS79BT4cUV9EC7Smk0z
	NktDDKU2l8xEPCqMQXRjNZk0k0KhNGy0/uDR0LSw4l78J/0tbolVaN0El0NXPWE5bUTY0hRA8kF
	GiSaDsZ9xjirl+TieHCoxHPNlWcp9z4M=
X-Gm-Gg: AZFdTZdPR04QeRcilWomodieRgtdzJjN5IaG8AwQKgynVi9Nc3fEm4VuV1VD8vPAfea
	CHopK8Y5j1D7b9qCRJbNGnfYI4JZNSLUbsWh8OYF2BiOQ7ybL4Vtx+2OFbK0Hq3eKRBLjIRaXK3
	OsaXX7Ir2oPzaGZ12InzJPeCuUtb5U9WLQ5xMRyuUehoto6bujJqPIyG8oLGaDicSeZX69SxKrf
	ioEXjfpAVpa8pjXbj1gJCSitiZOkeNDuUiZWtge7NCUob69xFlJcB22dwcagHn7Lp6eHqQIS40u
	bi1CRJSCZfyvTIWT/xmqaHGwlORAnwQ7bQuTmdSoZxbsbv9C/QEB28f572giclXkUHG+TMBQOlP
	CWlJkDunJgzuza+fTGx8vR+bgFfdSN3AOXy/EMTqUP0D6PmIQBxHb/bnKX+DQZkpnzcRyHz63i8
	MNpKrBYnxOzzPotFTCDvzjsGtSmxgLJvw/F6BKvgtLJxOEVJMAGY/mJGiq0FyPQPNpJSzpwNL9E
	lEsGFcPCnNy2F8b1mcv8gClgEEsAi6lN2P+9fOhVnpYEhrfmB/VygfGVrzVUdSX8eZ5Hj5eb81k
	/ylxrKL7h78yW/WqQVX6o2yFtoCslNRy2D4Um8Bl
X-Received: by 2002:a05:6512:3182:b0:5c3:7e6a:2e6c with SMTP id
 2adb3069b0e04-5c58073a89amr452875e87.0.1797697031529; Sat, 19 Dec 2026
 08:17:11 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6f87c233351595358fddba11d42171be464f0a65.1778309595.git.mchehab+huawei@kernel.org>
 <20261218231904.92344-1-ojeda@kernel.org> <20261219143723.1b5d49f6@foz.lan>
 <CANiq72=AkgJ9pO3cYSODAz-4uXhfzz1253jr5hsSfCXxP045-g@mail.gmail.com> <20261219165142.0b80fcd6@foz.lan>
In-Reply-To: <20261219165142.0b80fcd6@foz.lan>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 17:17:00 +0100
X-Gm-Features: Aa3M54rlxIOnWvhN5USZ5xyZOJWtH2heM0ZCMlAK8A4iaaG6H1brh9OY7svqhdk
Message-ID: <CANiq72=6HYu5qi3sp_qLwx90S_n7KoZpZper2u-WxR5D39BAhw@mail.gmail.com>
Subject: Re: [PATCH v3 08/13] docs: maintainers_include: add a filtering javascript
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, corbet@lwn.net, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mchehab@kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, skhan@linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:51=E2=80=AFPM Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> The conversion into a table was intentional: it is easier seeing it
> as a table than as a list. It also makes easier to use the javascript
> to filter it.

I was referring to the anchors going away, not the table, i.e. it
isn't clear from your patch if that was intentional or not, or whether
it was considered or not, and thus I replied here asking about the
anchors.

> The description is a lot bigger than the actual fix, and it was very
> confusing to read. Just 3 or 4 lines of text would probably be enough
> to describe what the patch is intended to do.

4 lines are not enough for such a patch: 4 lines is already the first
paragraph + link that just answers the "why" of the patch. Then one
has to describe the solution at least a bit and so on, so it cannot be
that short, but I will shorten it.

(By the way, a diff being short or large doesn't imply the commit
message should be short or large...)

Cheers,
Miguel
