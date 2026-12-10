Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899451;
	b=OHXj5OAxUi1W1NoTRaGR5yjHfw65ItiH2SGlWUdY3SvX1Z9sXrET4mmYnzetKERPYzEd
	 HGXy+k43vQgqJOiohxxFemQ3NQBzzxKeuUBRHY1+r4TrtcuXiNqtGMXODeuZxL7Ociduq
	 aZmw1ypaOSi4+7NlJGpcRJf+itub71NlOn9fzf0m32flu5Xm9Wkiw+tAPhwimSj7g1RG1
	 xbEjhOh4B14MyFB0L8wqzpjBUsDl+64fjTAofNOxWHZSjYZ5mxNIPfTwGjwxvFzADs8m2
	 aSDlinboJgBMqzan11rhaZDj4QzFXI1YT9G5BVjzmPpISTK2M2XqYaIyLmxIF4L0Itw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
	b=4FSo4LvtiTDcjoPoZyIu/5OR03rxlt1V81o0MlM/I9yirhDUqQS8zl3P4MKcOTOR74tJ
	 RiNrkZsHzgu/QtOdCyKjBKYizrKoVjgNN6IjuU7ku7FW63dvQekKpbim4X1oIB8xUCM28
	 jlBKDum/jBbQewQAxaEWDoki+1ICSaObKR/WDcRE7EQ8gcUP+9yERlFR2qpl0gg2+zYHA
	 e4zSatkSYXoEMnF9JielIY0JlljoRWzRLY7+FZHbHP4A3XXcTUXfMsUc38nzGVLNT45EG
	 uUUVYB2CN5lCmm50+8pmm2/M0iDfoWO72McM4sdYTWkrneCwWTeTfe1kKJbdrddVZaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1Kr2APs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACE6606A325
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1Kr2APs
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so4858575e9.3
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 02:44:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899448; cv=none;
        d=google.com; s=arc-20260327;
        b=DqQ67c9fAMtjdMbJ1BTjevOtAwhxZqS2BEwCfUBVSsws+KS5h82vgIsJhmFmn3RMrN
         dimlaOcittJDddeKf2cOpCEsvPhfokglRQPkEQdtQhsUd2b5vtmhrdq6EgAIHGr+lV8O
         tdBkL5WWFYEuzbZAjXwq9T61O0wAKeXj2a1rmfRg97qU43S8DVmHU6HmXNJDpHGlDzKL
         cduJDDZGiOQYpnVO4l8GahUopX478XZLbB93oM1DdNRT7MwQtY58dHd9VoBCFkJB+F4C
         pORQg7R70NNBNshrYuG2Jhv9VnK0vPXYBsjgdNkeKVsx3IsjUa6HtO9vPdkWYqBBGW+d
         MlZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        fh=v35lWJj7kwphevyBGZIfX1cCWsd2DhCWllpxgOSmq20=;
        b=r4pV1uY5Bhs5lMypDd3+xYMTRcw+OlZa1hRBBysrPrr5e0tsse1TPII1Sg23710Upe
         0/6oxoiqM4KtKABsLzeh6zh+8kGNzy5LwNZXMaFkHpUWH1m+dQiOY7mP5LAByY6k9fm+
         inEqBmKbJ+nw3Md2+fxgsrUML2kkKJ9ivBMDpUxSUsRVbgtjt2iSxkNdUs9R0omp8U78
         sarXi37HULzn1RFcEtYno3pnuQoMmxxpUCLZ6II+G6MlNV6J1CHmc/5VaWOoZ8To8tfu
         9yyoz0jynxgjcX8POUD+8lmju+v3ytviFihU6OXRcPW+sFpKNtRrU8LCHu6sFxBJKNUp
         M+zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899448; x=1797504248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=c1Kr2APs+mKj9QryYTgOntrAj/m2AS2nHz0QAfePMaXaBdANrm71PrVi95Z64N6crd
         Om3Tz4q5708h0DrfSeRnGPaiY1o9scF6U3n0JeIHKWwRxKX9JdbL8CZUci9bqc5qoj41
         W+7tXLGwFeV/JRPTAAFWRsS5EkEyBFwqGCCq2Ze3vgvWJhLodyU/eOvaGEKFjxNhG69Z
         NtKKdSh3VA2oQiymVzpOPHI4km+4rHDJnJZzG2E72OPCMJay2yxHho3z9XPRJt2G7Qh+
         pkGa+FodEvqUdqXsyhFfhP8GmN1TXM071bo4uRGAJSpyn4eSJiWh+w+3ntFabyCtOcs+
         Q7BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899448; x=1797504248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uH19aMzMzRkN6oCuhtomirqNx09XALG3M+0ki+zI4tM=;
        b=iBCl3ylkUL0MfYFm8ULydmLgkteysdo0cBFX2GRj4wLSg5zocBTkLi2hrgumvaUPrj
         X6vphxkXD0mkWRSt74vB9Q+/oLNdV1JVeohfMSWUYWiFm+OI9O55NYuyO4KWnQFVOFWb
         /yQiOyz0HEb0wEBKeuBhTpl/xyWMtZZtKMn/S6MMp5xBNoVB7zxtf2IdlF5XnoxxQsOS
         uRMUFf30oA3TMd8z4sPaaQ9nINVi7NvTuy214dElC6Cqnsm6VM60wYYA0ADE3cD5qvfb
         qgzdfDFx09/RGtiLTheINZ6BD2AjwCfqfI6LSkaiWMmX9IS8FQokxdr0K7722kpd5qYI
         C+ag==
X-Forwarded-Encrypted: i=1; AL+hErGcRDU0aZH+EaCL+a9itTsOHwjIK2yOuD7Cp95lQsxY1hqCxqeFjp/Ezbm18L9zbyjJ/wYBFTNyapXzt7V95w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JMC8IBvh1vVreXPqvGTkI/D1MD93xX++3tftvsk6m/YTU1ie4
	0ChYGiTkuV4qaI5v0pgJQ13A/YX8XDNbkCItm5Ejz7oWdadexc3FA1qER/smWIwGyoqFt/L4fWJ
	2v1idw86BdYtWnY2vM+jHSnvJqZd2RSuxM1+TYYoR
X-Gm-Gg: AZFdTZcXYXle2CDWiDqVf97k0xpeCtHyOvZPK4uRqVNWtq/egNDNpqjWYI8zKOaC24H
	AMM/NdpcAhLA7Z+g5ISjaUD1r6Ds7F1VtMGmwSICdN5itxzHmtOpIjuHoPuC7YU7kLP98DXBydY
	AI+F/lvMTI/l6s1Rjrsi5mUOpSImhWStCjlcitUxfazVQ97jex/JHNOpiyZCy83sb3zgiZTTuAN
	1k1SEGDuurzV2iC8x++gsuE1RorbADtWcQs8UwsYPE3aQ73BifF/jupGj1qrDIqmrp153Zc9rJ+
	bLCLE+mBqfWR5AsMW4mrjFLawIbFpaupPAJKXmVHCHj768coFEviVP4o59/FZmo1qVtuO5hyJo/
	tabg1hP5eXEwceW6dMTLnfgk0Ife3ojM5DsTWp1PhF8Gufe2/mADKwXfSaPJWZUp0hIi0AEHTkE
	2mIvhu9zUH6+vFKw4ouQ5AQHlKwWk8NceyT9S0THT5lt+QKDw1p/kkfKI=
X-Received: by 2002:a05:600c:8b85:b0:4bb:679a:86ee with SMTP id
 5b1f17b1804b1-4bc0ed3100bmr94078435e9.29.1796899447246; Thu, 10 Dec 2026
 02:44:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-exp-phy-rs-maybelocked-v6-0-9906ef758ec7@gmail.com> <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
In-Reply-To: <20261210-exp-phy-rs-maybelocked-v6-1-9906ef758ec7@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 10 Dec 2026 11:43:54 +0100
X-Gm-Features: Aa3M54qM1QYoE5ddsssoQSVJLDQRfKJoHKLUKj0nXZl6BSVvVO1MdJwXIdqPKCc
Message-ID: <CAH5fLghhLL_gx64-G6gO5zD3Cr6KomMucS1KMO1NZ8kMA-NiPw@mail.gmail.com>
Subject: Re: [PATCH net-next v6 1/2] rust: net: phy: make &mut Device mean
 exclusive access
To: SeungJong Ha <engineer.jjhama@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:10=E2=80=AFAM SeungJong Ha <engineer.jjhama@gmail=
.com> wrote:
>
> Every callback gets a `&mut Device`, which assumes exclusive access to
> the device, but some callbacks run while another path holds
> `phy_device->lock`.
>
> Make `&mut Device` mean exclusive access to the state that
> `phy_device->lock` protects, so that safe code cannot use that state
> without the access. The methods that use it take `&mut self`, including
> state(), is_link_up() and the autoneg getters, which read it.
>
> Document when PHYLIB calls the `&mut Device` callbacks without the lock,
> with the phy_mii_ioctl() path outside the guarantee, and fix their
> SAFETY comments.
>
> genphy_suspend() does not use that state, and the MDIO bus lock
> serializes its register access, so it takes `&self`. This prepares for
> passing a `&Device` to `suspend`.
>
> No functional change.
>
> Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
> Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>

Unfortunately we can't make use of &mut to C structs because the user
could call mem::swap() on it.

Alice
