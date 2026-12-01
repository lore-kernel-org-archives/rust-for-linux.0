Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144472;
	b=WfHt3XWhOAfwjnyYpZ3zY6y86pryFn0N+Lk7cp/obNJd/eN1NGsELeAUSE1wMSjPoUTB
	 pwRmVE1iDMLFo/MR+gxCkVi5rgnVoEuXK6ydTskvxhU5oDjtpZOHg5lji5PIXCEY8Eolp
	 g4cxzQ/DSUDYsBt0N06t13sE3/WayNbNIURkOhZqbkSxt/K3e037Q9ZduisOMEST6WsYn
	 fenngTpp2fJe4dSGT381sPPX0R6QD1emApPbaqVh2G++MdtCD8PCJlA/LVoDcxzT3WdeS
	 uWDSnamHdQSf/ac5fWgJ9IYTq7VBG9nJqmyAaFuMmFzYTI6tjDoYvbI9s0OKN1je6WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
	b=OyZ1K9sIa7F0ToeoYqe+d+6FD4K2yxMM+3UbbK5IeXXTiXyXsnE0R0ZAHZkmoumaEelf
	 FbunxtS6ivWv/oAL7I14Fyhz562hjjlhofBtB+EAwvsZGA0ug0l+su7kJA+/wxE176kC6
	 C8Pe6FJOPobeaEp50iBpsSThUwbyAcvoB651DKMznGqZxh6Z+esHSbwmYiVUZTgqI+jM1
	 T29LxVxzTFpqtr2REppru9Zecp78A9GsSz8OMZlwkjN/c7HtUejjLILAiHHLVdd+oSIZy
	 mNv97Est7bj8sJik8V2xJ5i91XkpfnUWVCh3Qc0jkXJXKYqzo2Ij88oiL6aw8cNT2GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5eea5bZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC80A606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 17:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC80A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5eea5bZ
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab30d04674so12144361fa.2
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 09:01:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144470; cv=none;
        d=google.com; s=arc-20260327;
        b=ow9hnW+mGD+CfZPxPhqm3QFss8hYxmaXni5nfQ3rfAaqxduRdGy1XQ/nN2hw6aVv5h
         WgUilku8lpUpD2UWlUAp5TaHLM0ws/e26bZL3ns8AO1nqYxbbbEqdp6OYUMmSv/vr5WJ
         uVt+yGA8GVHgLqrrcrD98XR6uKxSFfJoyyUGW6E27Ccxb3+4S7lbn4wiij5tXS5hWJiS
         NK7MrZbQ7+HGNYxdMh2GEvoUgo3dC+EyNTHyB+i81Hzynw9ySBkN29f5RQetCDDRamMD
         HtX8AbakRgRXB1528A8SG+dh1qExU+OjczLcKy+PqBdkJfQzB8ppEVS2dfQD4aMbWSMJ
         p+KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        fh=3neI/howRYCGRYSHsq9h1sXXVdMtJQZFM6zxnIl2Bcw=;
        b=SgSUutNTt15hlRmF5j+AsTiWuLoQiIKd6UsrrDujjZ5qxzVfa9VR8sAnXK5WL/FHRl
         Stl71RMDj760+FxP464C9lSYDkPYau47vRPS6BxIq/Lt+Rs33v38tNc/C08Ng+TSKuxU
         n+LXwnFaxVDQVnh6blqqNMvGDv+JHOK8M+1N/Jg5VceenD1XIrjWapGTlbBYyAXZMF76
         cwBXcQuprEHMbiBPoxZBvaiCkLtdfdQjO1NqMTEo6UhL9quamsn8bgJZ4DWPaNFAOraN
         KP/iCJJZXrf1NAoRkWiW1Zaz28brJyO37YrUyDqVajIbFP/4I2k7ltVlC93glmMdHLkR
         D2nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144470; x=1796749270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        b=v5eea5bZFynu5iVuvBFR90SOGwEHIOqmsJFriKKFW6X/h+vzul4vuvkjaV23Wktg4E
         N67SrSeYqeSzjMfBTVGLLXEPsbbLluHtaifp0ivKbYs/0H68s9SCte5f00fau0Xce8KE
         BUJFhutFMWxu38ZzNeURtn00L8YzeOT/apycKS/7v3yovFPoL7Z/tEKUtlmKHRhycbKA
         5U6rkdJNGuisC3SrSlBDME1fakUF/s0SFwNxVsAjh2DkabIHcNrRfuTUQLRtLOIRraCk
         TLhOudND8V2fd/GbLIwmMt4c0CRgo1vggewrQJ02OGeMlNWq+ic3yXvWEXF3qA/64WRN
         aohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144470; x=1796749270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        b=aFfnV6GHC0sHqiEZ6brXUQ1yy/fdAY0Mns+idcpqZoSIA7j4eS4+n5s38yX0vFqkx7
         ombeEC2Ng4kGKGebezaZJcdPesCZOj9nnrd9bEnR4NkphNIhct+AKVGCgwi3dGrDpN9S
         cVUvfED4SpTlP9GkInwZzyMulMVn4gffHbnmB+lP0skeOC8aVYVVsX4JncKvTvJkmMU7
         VZXB9u2Z+BA0ajRNTL63PPKH32t8Jpsc610ir9URuEq56xLCVujeEfbEQ1jJ/oVX0ume
         3nK0WoqjoQdMZ2whbPZ3TgMiG/ULZ5Orlg92SA3JAsOcoOdra3+UQqq1CA5xSR+oAT8H
         Cp/w==
X-Forwarded-Encrypted: i=1; AL+hErEi3+9G3yEgc8SjG4ZepLXNCvxnxEpuOQqOy/M5rwK65u1Mpg3YFEj8cRY6FUsl/wGPXKA10eydZYOZfkcRjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SvX+SyynPDI53++gY0/g9XaZUBYSWpzwYQ4sNSEm6CO3TNLPK
	Oi9ZRILOS+KAsGJKD1CVqoR1j8pFb0bYVyiK4OzSwUA3OlVW0e20awU2LCLR6C/oimnFOT3HzwL
	sOnPM/QqLi750SIUquyRk32goN2OLC9U=
X-Gm-Gg: AZFdTZfALRaTzpgNthnAOr7cic9tJU1TOhM3BWtd3kwazYGiJxfYhkTM94AfWkyFGdB
	ZDATABQfk2n2BadSNw0Qmei+IDqGmSsALoFZpEzr9eGAq2H3hcDgNzyjtZ1vO/QvyUepEZQue9G
	FfSci0k6d18aK49lSKp4zf06FCn7ugK85UM1o0qYuZA6YnGk1uo1rOjIv9gyOEYf6X98ajEbhAC
	Kh1gBim9ql1A29OpqeoGNBXPxPbVfxC03au8wRWK4ZBNnXPYWeNRr+mMCKcBbyeGDKmqm/w3Ka6
	objrWHRGw4dbTydNNugwVT+1E0tLY5At4U//AIzuZFby+8xf7wnrPzPtZ9zmpf6s8nmu9vmmCvJ
	yyvTTjmn+fJNbHs0O0EUHquhkKlqqrb/eQXKXKFPCONdsvRjrCRc0QdD5fWA8Jv101S6gxYuMAp
	OBhDTWot4nsGpuOsCEOPIXYWJzcQxaCZnOUff4a1olEFK4oKVMNoAdDBEQO3I3IvXCTCV4Qvv4P
	f7jthQcmOc7U1KylPyngwVNJm8TWt6UEd23Ylfze4S0e48SghQbQAF4d43s5bGzNaudUnUH
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14792424e87.3.1796144469975; Tue, 01 Dec 2026
 09:01:09 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107-rust-bindgen-workaround-v2-1-a97b7a956eca@weissschuh.net>
In-Reply-To: <20261107-rust-bindgen-workaround-v2-1-a97b7a956eca@weissschuh.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 18:00:58 +0100
X-Gm-Features: Aa3M54qxBbUR21FpUlY_qgRNAZGIB_u6Zftsn5YK7KUeUeunGGFIpBGjG1s8cUc
Message-ID: <CANiq72nRiA5pHu46rp4B-d8B8UM_HB03TLODGPsoX4OUNRFmuA@mail.gmail.com>
Subject: Re: [PATCH v2] compiler_types: drop the Rust bindgen workaround for BTF_TYPE_TAG()
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 3:46=E2=80=AFAM Thomas Wei=C3=9Fschuh <linux@weisssc=
huh.net> wrote:
>
> The referenced bug was fixed back in bindgen v0.61.0.
> As the current minimal supported version of bindgen in the kernel is
> v0.71.1 the workaround is not necessary anymore.
>
> Drop the workaround.
>
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
