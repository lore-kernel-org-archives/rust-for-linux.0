Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796894071;
	b=ewf7Ox1RU9Ygpt+3B0wrdasg+Ge3ZLDE+VvTYzFYB/ZSlWc9JywmWLMvOIpiKPUWzZSv
	 Vb6u/AUNEDcu/1tUYpGC9O26Ui0DnnOhjJOiMlC3RnM0xgXTwXg6Ek6vGiU8xu+3rKnos
	 dVHEk+r54cHt+Jr1NO27NeAzEbQj9Uzt7P+Tza6YFeH15WjbYYWhe1okm0g1wBS6H7DO/
	 kvTmzI0qUCLaGJL8oGHaKho9khoNXebCQwjWI5XYNcZr4QRjjbn1B9uVRHmm54XWSP9lU
	 xQhD5QKtUKuj8re3I43778l/0dTIBD4IfJZfK2FAwkeClDZXQsV1zpePuKWFoOSPdUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
	b=p6Tz7QXd+TxMFRNOc8KI5W4Rt5ckx/LW9mxUsT4Uopn5al6LmQPpRIM5BJFFYeaXErOr
	 PuX7B46dTmEdHtscjBfdIO94xm9Oo1BzyFoexQWau570P8pymusmuJYxynGokRIJniI2X
	 uYB5yxdxzXlYMswPtve0XT2Hr/YVlRZDv7TgxvqN8NQwe5WqeBuJUpG5C8XQff0UXB05Q
	 hEH1oB9f+CKrlUn150t+XN69bQiGhlVpuQ/qa/t+14wZRInUr/KqwHdbVVpn7dRmwdBVm
	 K9wbVF1rVpTBgPTTEI4FSRbP6Cp9ItBB9ecFsTj9ZgQfBiLkemSG+GkCPEawkTS5Gww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9WI9+We;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F8A606A32D
	for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 09:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9WI9+We
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02cd1853cso2840461fa.2
        for <rust-for-linux@vger.kernel.org>; Thu, 10 Dec 2026 01:14:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894069; cv=none;
        d=google.com; s=arc-20260327;
        b=Ujua4cF6BEoRLHFqlAe+OvPwJSK9a1URmBfSbco/lPg6x0XqXn1e/h0BfWKqB0cwlG
         fCPRdLyKkoWe1cvCgk8QA9Uv9nEAwapVTUVxR/3afvjiMX7yG1CR7Y9ubVbNPD0V3uqI
         cEIrviQVPm6FEFPpki4346LCDQMJ7TaqpzOUk52tvqhEvdg2h18DhepZq5ozF8/zrHtu
         R+GmugwqxWorNUyYNef0iNonhaUkMR8W2YBtqqQzWoLpF1uUYNfb/PEIN/VJrlKmrMB7
         OtlINuY7258jYinPlkrA2k/K3+SSpkXA45cd/6FmQVDTAJwjv5coguQcAhnrzLw0eYsF
         Gl/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        fh=rJXMNksffRmpdsAKC3+LFEDXDDTYU5JHKDWaXL6KDcs=;
        b=RCeFkPn93yhTFwnbZQeXNEziGcu31ayNqXgv5WTtmr8p3kGaeWasMdSIgg3lXmj/9U
         acaOv7YCbsKOMxRpCN9u6tRagI3QDI/Hvbb/V6BJLfanaiEohEu5RRbOTPcyJkgIQB1/
         DCGx+Cm142ohM9vPpqaV/pWsgZzFbmy3B8FN4vawAzzC9H/ZPGp0Fwbh2S9F9kj/bK9y
         U0QNg75hQLb/AlQmLmMZ+LraNeWQeh5ma/qAS/ZicaqINdjxxliwLj/owUiez1Ebl/ul
         ZrHecbyz7l1SsoAWvncV9mpYIugO8GNX27UhaSorKVMtjCOEm0xl+Vhiww39X1zcX55M
         G11g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894069; x=1797498869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=v9WI9+Werm6V6oL8m8IP+o7l/De8eSdW6f9N/d5vva6r++Rzsf+VdT9CM+3ucAPYwL
         z4+pyC8OJP8cdX8NAD2+Ka6N9CshmXciCq7x56DmA2pk5I/yxr156Fzzfrp7IXCMjyG/
         q5cgEsmkwSYrLYaXhGS8u1xxRpdwklR2bX5//CJZBoLmU8C1CMljsQ7WFy1YrqJiB6gM
         9cByIhR1J/b+Fq0e71sqJbpTrN7ashDjFw7gEQIzphDSxOahbGItgV0jE/MdXJRNWOXo
         d7Zd7qJ/l6s74xfPjtR2Sar8/ZGD1baeiu0LQpoDLl4lxYzXKIVKSlY3E414IK/z9q1a
         x/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894069; x=1797498869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=NiAInotP3TDlZXtHT9Gucbr10ps+/hF41SxhStKa8Uyi01+mdtRMZtgMdQetlM/ccE
         di1MyXxUTx4Bpa4UPdHUaMJ5dKFTs//TwTmttYNt+u3+cOBhSozbouk8KzsAGrKlbfXX
         YBcR5XW1imozEWk3Z/8GBuO1gAL3x8Z7zyg4AFQ0iyWPJUJCYoHpu7BE5r/IqtDRJwLr
         aMeSC3x90r26ryS1bAw2rQRu1fpju6UgQp4vIaylcvyo0SgI9NUBAet6qbV8221HyLeT
         sKpDSgrdBtbjcmXmtFKkwJcAb7MTqYRMKpITFslRVtusGUmuK5GhAV+zQxnTJe0KZXHZ
         6xrg==
X-Forwarded-Encrypted: i=1; AL+hErFSHRltqnySr3hI9j+HcYhcbTntxZYSOBckz55VzXVqBzI4p2Q4XewH8u7c3r6DB+jiDNmWWmzxNI1HQOz0hQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzo+IXWgzVmKchsuBZ4y1intbWZf52vWIBXXcVusT6PI/SirJY
	r+iGSQPH4VaLoEEIkfbz7/gYNcCLuH5+fwGTGXCIJRF5Gi8UbD5XsHs7MnupujTFeWecEoNND0S
	u4BKNCtIv5si8TEjVYr8X1EXjfyFALAc=
X-Gm-Gg: AZFdTZeuBz+IC7JA6eOjxsKhLQ1XMlwyjj/uSU2lsdMTOl0UcJk4dv8i5YHxxzmYJIz
	bsTzZI1G4khUBrB5pWVlkU+nA/ahCQLeI6UPUCOXA9PO/Xi6cJDXutuTMIVgw5O5EXcBKZNFoaW
	oqt6QAQizPBvjkd1PPLnb7kK+tYQzJ/WHbaarRffePticKch+W/vK/pOMSSX9DRuGJF2b0fdGeS
	Hh5GtVDOsZLO/VsWJXupdtjvfNZVTHwGA2HE49ZvwFmBvprO1Pq62msZpzIp+n8CnaZ7X5YelUz
	IT6/VOQUqahLHTkxOLb8nDCjdOb3FUHmh8L/PEvlK7I2eOjRjKRY7SfZgRT5ln4CKnpbixuv9H4
	KrmdYtP/n+8Nl2xYAWd1XXRLMPgJTzCiV50bVUZAh4RGXIWgbVbVqgqDsz+is+nCqJBXoOhYnP3
	TgYOpUzsszG0PGbReeBGNA3J/HUOy19ZSiZE9z8rJCU1bUr6QPpi6atM6kv4oMgTRS5QJRXb0Dn
	XbIfeGQQamukE4/i2ACdA+DDmdYCQ4hwR0duAE7Tfnu8uWUck1dZjZyj8+mUXHvhX2Y/D+wfA==
X-Received: by 2002:a05:6512:110c:b0:5c3:9015:7730 with SMTP id
 2adb3069b0e04-5c3b4f4b769mr1632106e87.1.1796894068555; Thu, 10 Dec 2026
 01:14:28 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net> <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 10:14:16 +0100
X-Gm-Features: Aa3M54pMSJvDwboxPshrq6HSnzILZbrFPpp3J-kInNFmxRJjBE9Sy2wt9D6OVic
Message-ID: <CANiq72=A1STN1L=UiVD0hC6jttFv2WU3YYa7BWoVCyosP-jrsQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] rust: build_assert: remove macros from crate root
To: Gary Guo <gary@garyguo.net>, Luis Chamberlain <mcgrof@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
>  rust/kernel/firmware.rs     |  4 ++--
>  rust/kernel/num/casts.rs    |  6 +++---
>  rust/kernel/sync/atomic.rs  |  2 +-

The changes here are mechanical, so I will take it, but please shout
if you don't want it. Acked-by's are still appreciated, of course.

Thanks!

Cheers,
Miguel
