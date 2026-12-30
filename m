Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598245;
	b=oSCa5AWtwe4omymuehF61sMrkiix5/yEzS8PKPW/RErfaHdblAYdOxq089RQb7LUm1mf
	 pvCtBg21rNB7YmaVEfmmTcLs326UN39acskM4VF2c8DVb9GtNaYRn5lAGS6t84S5FVrzM
	 zNm65tbtYdvUedTdMWFW65heRrrAfBEPiZZSEWmlcaATBZSPoJjLrWxVw4Pr/vf/aLKzS
	 ele4lOsfqe3cy+N3Ah9KGsumwG5zruBKYiS2bTz0ZGVDvZeRr7m7wgOIiTamfnb1QLC9o
	 cR1rrLk+qhQMPwFrdQV2TrvY0mxT9el5sChWgs9qKj0pVxpDWZTrhumlWWoof+osnlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
	b=35tFrw6Jx2YckXfcDhsFgE5ZZTkGC9nJgcyCFE3oDO7Pst8veXe9nsZaZxeXeyJovjNK
	 1BAfpH9IxhqfzYKB0VA0Q7krBnolJldP2tOsmBq0G7u9V2GX1SOMvMD56OQ+D3gNbTr0N
	 mD2gl7H4HAW1pea36Db74lLqZJyEeo6QKYKN8sgBKm4xf5yz12qraPjokpcNXgXmqeYpM
	 +K0SQAgprjGcp5mQH0zgs4MucJmVtIX3KbNri9Rg7mAn4jjXigIcWO8wth6Eu92Jfiajb
	 rZ8ATFdo8pfNAluK95e7n2h9Lr9wVKRCorxNtDAMdBclQ/E4KVkUtmFh0JHqIA8CaSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C00606A683
	for <rust-for-linux@vger.kernel.org>; Wed, 30 Dec 2026 02:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C00606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso3696206f8f.3
        for <rust-for-linux@vger.kernel.org>; Tue, 29 Dec 2026 18:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798598243; cv=none;
        d=google.com; s=arc-20260327;
        b=mSjghBJM0HTektG3bVI4CmJj7GUAZf6mO8Xy7FnXHwb8cb2TZqEUOV7iv2+AhvWWDB
         OOK4MyTV/r04IhJYzJdd0ZE0rXbXL9WIDomS0babELby5Y65GY7gPuPTPpUEvg7JtqsV
         KLhoJuxaHZY08be+MB5D3pHYQeYOPLKsiLg+dYwkuDAX0rXBc5RU3wHJ5K2qp/YJeLxK
         9aEla0zRMo1Md52pnK65HxPp0k+AGbn0+umtEUtBhcIORsNRrRB4peK3wdpjoYf37Dk5
         qU/3OFGPXxQgTaHzkGAL8lUIWF/Wmu1cNDstV+I8fnKIoCt6hkZoBJzHvmi0w9OL3d+/
         4GEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        fh=oVAUS3svxHudmQOMHe2Y3nntucsA+/XZFYMrPaUFSUA=;
        b=HrOOZFNw5UG5J5eeTXFpbpjHPHHgQLsBRQyTmB5+H4+TFkbs/8O5TE0cq5lz+w6Rjc
         bb6pqRPlPaIsLGlRquKAu6dlUJtCXSrjcSlmHkIyCUmmiN5qFgU4RV+Rv4NadgvzyQmC
         t34C/NPAQdMeH2Ma5PARZE+pYkXGryyuOCDmcrM2yeUjm8myfuGzh0Lg9c5lmS/wMUq0
         KPe+TtOJn4D6u/DPt1MyJeOGCYrsidmC38STx+ZI9pvgGeodXNvOvHFRxZvQ1OUAWPa6
         ED5lPqg+2g/nEPVwuHNmKGVDSYHYoM3v7VeO26zeQ+k/hiLItv0qlUIz3KRc1MtcAFHy
         Brsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598243; x=1799203043; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=uwitDaZlnfizxqroGUoKYPftMeJYOZD7uWpJ6PfkEhVt3iPeTqAlBYW/Dc6yjhNewg
         rgvS5djYUIjb7OndFdnUiS8IfUouJHbrGsSSYrSoEb7HVUneMCxCeFunay/A3W8hnpo7
         tvZamoCisgucn+ajPl+d/OXS9V/VlUZIBS+n6nMVxT2bQ8jDmPHAG+AoOW6942eXcQ7Z
         Ck+KKV9Vx18vH9vPtkiU8C0OSTLjMFlELlaEomqT8dRaUoJEz7dLd6JBaXFtlcCWV8db
         VarCIoDL1UigjZ8dRE8IdSPx7NmY2iSDoextZtvAhFS+Xejhnk1Be2YYYsuK2NInXK1V
         Smiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598243; x=1799203043;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=Yyk70ef4axVzZil9cG8k61NLXQh/lozDQh39m3CmsJKn75uM5kmGjgoTtr+TRSCQGe
         2zP50RZcJKyAv0h1jsCiZvg4GGv+NSnkN6R2TxregLBLFyGAYz8C+kK9G0kcFMM1wMjr
         Q6Ig4T1S/y+dYQcXW3cWkSkDjSzikI4jqw10L00/bcMbvehk8kKx7Cnc6tHPEimUxn1C
         aDXle/CeUFcMlE51N4pjoCNHQIhNX7dzeraUfHPSow3fUybgf/kBEX0J+XSJ26XnKUzm
         Z0rWmTCn8/qnzByX+9cBd68CLHUmdSS8a0pVghXSvlKEyY0XlpE9bALt15irwFzIAErQ
         Zq1g==
X-Forwarded-Encrypted: i=1; AL+hErH1aePEw9F632iWEryeJ7R/GajuFuDbX6u8rBOmbCA85HOlBckL1XpsXUXQOTliKXzJtXyCnxEeA40QfrAvEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3amuCu1FP9GfnIJG03BYkVHBP5lX7U+WMZqwUvNvuyAwECd9I
	kGI6mj3XX/99vP3Qhu3elNsAIMpmlBSGRMyu2kxjgWGy1wWkanlBTXx4XYFEcP1RrvKF9weg1rN
	1LHxwV/fDhARJZqtVJeTHuKoGvqmfGpA=
X-Gm-Gg: AZFdTZf95jZN2d8VnTuBDabBeiZoumAlojxDo0TXJghYWQOMwpv3MCA0zeYsAbE/Ysk
	n2Tvfn4MCqd7ODAxoK0TxopPNYuTMdC03YrOhe+SAjmr2JP4m0PySPIQiYAITH//mIIQG6NX0KF
	uVLbkHBsGl8Qvim6eGE6ceCFmS7k7jD/ir0VNo24qYGzHFXFKFXu8lMxEZiiye0+D494ZbImBmV
	iuHte3p0y/3lZiXxr5uuTJ+J5+gyw/3njq4sZzFEDa5xWSMXoV9WVd+5HsAOMF579azsxoLC/Ro
	bw2Zyhl6y7p7hNncBHTMomdfgbOOGcS6v3y016bxX0tjg0c8TA82Cvqp0AfjdRPYms9qIvg0M2O
	mwnv1lBrb9dtB5auOJGrfCt4BFqybtP9qMi8YmD6ozv/LP5KBClX3sIohKSVt5ThvyAUVtcCb+q
	+Tn+Lov1HshbK7YzmeNU0=
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id
 ffacd0b85a97d-4effe7bd73cmr37883684f8f.28.1798598242894; Tue, 29 Dec 2026
 18:37:22 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com> <20261228165453.1e4c3a61@kernel.org>
In-Reply-To: <20261228165453.1e4c3a61@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 30 Dec 2026 10:37:10 +0800
X-Gm-Features: Aa3M54q1Aa9Dg8CW20NQiOWM_FTOSX2xsLxl97PvKL13_KGnepw_BaEPaqrQZPw
Message-ID: <CAGdLfDc0LkayUpfe33QyCfzL2eGb-z7EOMWshXH4hQNxiL8BzA@mail.gmail.com>
Subject: Re: [PATCH] net: phy: qt2025: request firmware before starting the MCU
To: Jakub Kicinski <kuba@kernel.org>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jakub,

> Presumably it was running (boot code) already before we started
> try to load the prod FW. Entirely unclear to me what you are fixing
> exactly.

My concern is that the MCU is explicitly released from reset
during probe(), but is not put back into reset if the firmware
request fails.

For example, when the firmware is missing:

    phy_probe()
      -> qt2025::probe()
        -> Assert MCU reset
        -> Configure registers
        -> Release MCU reset
        -> Request firmware (-ENOENT)
      -> phy_device_reset(phydev, 1)
        -> mdio_device_reset()
          -> No reset GPIO or reset controller
          -> Return without resetting the PHY

The TN40xx driver does not appear to provide either reset
resource for the QT2025. Therefore, the PHY core's error path
does not appear to reset the MCU in this configuration.

Moving the firmware request before the first register write
avoids this situation regardless of the initial MCU state.

> and you even CC stable so you apparently think this is a major
> user-impacting bug? Please explain in the commit message.

I haven't verified whether leaving the MCU in this state causes
any user-visible issues. I shouldn't have included the stable
tag without confirming that.

Thanks for your feedback.

Best regards,
Shengqiang
