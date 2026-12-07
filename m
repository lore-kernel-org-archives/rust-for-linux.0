Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647324;
	b=mbJQDL5hhWUsiYDiFZe/4v/IAEKe9Qv/dND03pTLDDGp98iqPSeErfsZKfQoSCAwSbxy
	 QMAj0WdkAUFTTLpQZKjcdqLEfto3cAgO3/0kJg3GcIYIpFkf8ILp/YYFYkfOPLkcrs5r9
	 BB+AfpHIZLH/2MJtHoGo7dAFxAhVk+aUCwidNLpqZN1vODu58TNpITGTERQPt3b0GqDfW
	 FXAVGGFe9ItpLdXdEgIxcJdIJBgwl/1JyiaQT7LnW+4wXkKLy6chpukAv1hFv1XGAdc+r
	 d2ABmEnBbSah41MNVb9fAHjdB/XhhMJnw7Ykc9AHJHsrumxyzBf7TZaM+ifcl9DDp9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aTYSbMAjbhLio/MSrRyifP1Rojw/SNh54JWWDma9bOs=;
	b=xDltvksCSRZ2CuselhIwQ11+I3wv9BwubVs+qL7DFlLgA2eJQ5vsue6BLUPXgg/e8gAa
	 0R4grLu9zQtH5g7homt8YAXhffF/Y12Dd0EI1bCys4EgII+UhihemynkAyP4/AuiQ8TcN
	 9VPo68KK7/MgXn3A2GKPyRS9uTN1pq3hwXzwRqZHmbq3fa7oxBWHVzujx7qQH/iZu2CaL
	 Ti+Oe0SnGSWPzpMygZT7/PRHrfk/XwjbAQ3/b+G7nIdtpqiWKk+cfRjcHRKg/AcjzVcKL
	 Q3NmrnBs+zGIJbA9L14FjeGekVdJHqZZff2iqAqqwwid1T5wHaQv3Nx7/NduzySGCGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TitYCuGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087EE606A31D
	for <rust-for-linux@vger.kernel.org>; Mon,  7 Dec 2026 12:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 087EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TitYCuGM
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00c727a26so215824e87.2
        for <rust-for-linux@vger.kernel.org>; Mon, 07 Dec 2026 04:42:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647322; cv=none;
        d=google.com; s=arc-20260327;
        b=hUDui4ozr8KdcImQ3UXQHfRR3K5N53RXgLm2MbFgSX7HWQ2sdRMVVd5FymAgVaVBek
         rKgipnE4RYeWiQTW1GtfQCLS6JrGCITMlXzW+urEbDGlvYwe23yY2vV+rKqbU/Vhduic
         YerUn/2m8Ypm08QDLjqspt46L/xkL2AO+5qviSOWRLWdI0KOUZwfBgOHQsmG1jjKGczs
         tVFmFQhgC1ZB1tDC6iVdhn2MI5YPbl2KZBEaHeZL2no+erYxGpcqUhdEy1dzKTdpXljT
         30eGtVmSeJXVBYKuDUKT6Lx00HTH7+M86aBH1bmY7poQhvYhHc1kMNzSKXQpKyFWqwXR
         cpaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aTYSbMAjbhLio/MSrRyifP1Rojw/SNh54JWWDma9bOs=;
        fh=kEzNpl64xdwQnzf3JqCZvpyCd+fOxFfHF2e8H/3Vou8=;
        b=BqYpEaPs7LVD5hNwSw1rUv+YlfkohHoMPXUu+g1yi3uK4KlJc8grvIlmkGh7sAAsBR
         08tZUVNEcS6qPJi2X3pdrCB/vNlxnzqRdmyzOyIqLCOphxbgAaFunGwgA9sdGBQlE9wW
         oyJfscgPR1X12C9TPE8posynym+MoDWUIBNYGxfsL06g93oGRE0zK00HavcJUbAAmST4
         nd4NoT4VhErRmnVPmV1RAxYB9QfJ4HQwcMNpyPKkxF/GXfXCNwr3OnLJG840tmHe9lU5
         KB58oiT23CWwlkAWViMuOF2vSHf1kOV3ceq3pgX7THAqW1X72F+2v7hDo3wGTf571ye9
         4eLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647322; x=1797252122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aTYSbMAjbhLio/MSrRyifP1Rojw/SNh54JWWDma9bOs=;
        b=TitYCuGMIuoyHfGJeHJttx4y5Vw9EoBpEYJfRSg/dAZa0Iej4tKYeLGi5UgNICnJQB
         00VbycnW2jSNi3eZWUNEWau0t1LvnECOdXnmp7hQWxKX59QohgukASTVHc2hYS4DdrXm
         sm+x3TffMbeS4OC4aLXk1hbBm4vDCg3fzCoRJykgTigMrLvj6O0PJGB7sBWH4Zg7liJ6
         TGgcXb79J85o5Rnbt1W8MpjP+D+MZaCyxaldUbcqpRayjVnqFbiBCOfAO/QEWm70k56X
         X7Xr00XpZIs+fYVvYbF2P/UjTIcdEcceGtjuHcQdUGWS7fIoCrgOpP23b+OdgQMrSzYa
         4BXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647322; x=1797252122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTYSbMAjbhLio/MSrRyifP1Rojw/SNh54JWWDma9bOs=;
        b=KGqQzNChL15+FC//v8DAKKh/SFZWSqWKLJlk+EIax0VYZYw3uCA4hrTDSiUxvA8/2w
         +iSW0+7GrToNJYEdDAPWCaKUJbecIavMWtWaHCAkTvkPsijfudkRS6v1ahyRHBpyeevs
         V+VMINwlmmafYMI14A0vIBQqGUlfMj/W8juw9AGWKjL7XazahSCJ7Bk19LMzsHnfdaj3
         ZDiSYJ+xaV0TfhYPsbImXJg6h+VIg0LDuyoOqcJDOZHoPN8yv9sjiJ9VcFsAlU1dR461
         8SGsZsveN7RYDRxDnRYq9ghWR3S+OPcOvQOdT3l6jtdwdISc2FfU2nLIQ4esjOk/4+6U
         sBVg==
X-Forwarded-Encrypted: i=1; AL+hErHL/G69oJR1HPVmUBsUgOQWpipwG5Ex7drn0SgomA0IBaP6T5fwikikl207br8jdvKtNQ5rMe6RWckUGmnFew==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1QCnX0GU0I1k05sFXjA5dsu20iB1rjNc8wupPp/1pTUjILZQp
	7IwRJUyKNdvxSRvhgl3w/4wpaxZCummO/IECj0XaUnZGauHvIzYyLqM/P1UzkfcjLxO+rq8F/xS
	KbRLwyoj/xiCev3m7b8Zu65K/htzHthk=
X-Gm-Gg: AZFdTZf8VfZHq9vZPlcyWDoX3OiTBUfSXitdHpg0zG8S+Au8Jy5aYLA5dDuTmU23smu
	qWdwE4K8b+EGh0MOQntTPg+MDZeSfs3upaVrkjo1RHNcgdMPv+4jjft64eDAlSfzBvRkUGlIj46
	lQDiiwvosoWifzo+x/6Kh4tjRt5weUUyS9SfIGjfu3CQ0p4C4LrsyzljGXQtPHfpcMZkGWBfG4o
	COTqHCQKHg2JrVNT914xKLkN5HV/WhViYkbSrDo/lN0c9RMs6qeTemJfGmGPd4btJ8mgPYe+Xav
	2nCbn1yo0Is4R3KHCxlBr/yj0mZMvMzJuPSK0r2oZdCba1gBDVw/APClHWj/1JyYtiWL0He1lJF
	s3xPc8/pEg3+SxKxHXfXT17pWb1dDakFLVHusYfaytF0JU/O9VFgMSfAaAltXRaPOxpOF0t+m7w
	j/MwixmftMsEJYXPTpf9/Bmqg4d+PtLpPbqDPfRLE5tIomtdVlULbi5qFU84xGY9UeSJTQJyIK7
	S37iY/4cfsnLawFxOE7r7c1XL3FKQc397vvq6yZFseGJZJasqoZ3pzcnea+f/fULTLw2pzD
X-Received: by 2002:a05:6512:108c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c38bb1f876mr2278303e87.3.1796647322060; Mon, 07 Dec 2026
 04:42:02 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-dev-prelude-v1-1-c93babe3c9d6@garyguo.net>
 <20261130110948.3390932-1-aliceryhl@google.com> <CANiq72=3i-YoUzKcrEwESVjKsso-++HOsyh6=UMD_Ed9wVHNng@mail.gmail.com>
 <DN8OZ7VJOF32.1PTH4U2TXMLLK@garyguo.net>
In-Reply-To: <DN8OZ7VJOF32.1PTH4U2TXMLLK@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 13:41:50 +0100
X-Gm-Features: Aa3M54qGW7DmKTeYVTzlVg97XY_QXEglakCHhg4SiyynvxXIJM8Yjyxf4RIpq4M
Message-ID: <CANiq72khkbLzXAPVQQLYOr9k7_8bQdNEVGNg2eKWxjUyb3ouhQ@mail.gmail.com>
Subject: Re: [PATCH] rust: prelude: remove `size_of` and friends
To: Gary Guo <gary@garyguo.net>
Cc: Alice Ryhl <aliceryhl@google.com>, Gary Guo <gary@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I sent
> https://lore.kernel.org/nova-gpu/20261130-dev-nova-num-v1-1-6f8e19907b9d@=
garyguo.net/.
>
> I think we would need to wait for next cycle to remove the prelude import=
.

As we discussed a few days ago, we could do this in the merge commit,
so I asked Mark yesterday to do it for today's round, let's see!

Cheers,
Miguel
