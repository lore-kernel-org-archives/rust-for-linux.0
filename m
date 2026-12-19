Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797678482;
	b=EeJaD+YDja7OWd+4B0cjfcL9vTGwiQ5/pCb9u+/8y5rb/uTX2+ig+ONM4Aa6hwXbD//X
	 zqi77opLnhVUh0X11VE7Y1pdqv2w13lWBnGwrQ5Ck0OYONnfBx7iLp/VXIDPcwzqzUGzW
	 iRVfsgavIkXUAI6HEv3RLrMD7+IN2OyXyyN/P23tJLV3w9SSr/nuw1Dyzn2NkQopQ8fHK
	 P3FkMe6zGTPJPbTmV3aE5/XWSmzwKqRKVAKqGCmTrAPN+z5XZpo04v18nJuo66ZNdG6ht
	 Q5wMxAB6NmWJGIaKoPoEIXZRbVIVU30q6+HdjkWGU10NXkDEw+UW83KOqjrHWPTtLjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
	b=DV1A7ocAMlXbaK/oRH06QsmE65rMILy/yUIVziO2QeuxtvmYEJT2sBnqeFS271gN2St9
	 NS0huyU9SLkAwm67POzxb1iUNfx2+EZJPD00Cg6FaOYItg+3j8+VaREwShyvXdmjoV9pW
	 yKclrA6C1k6Eoky2wmmVCbJDcwrzIIg9WLXRDr1MAEu8fKEpuWyWHW/t+kbs3UPGyZBjM
	 WSij85Io5/N1Y2bpIczHmhoYmv8xQWZSt7h0QvP/uigGj0qE+2JLEwk8x4kNB/5KFwTAu
	 drAvxFaiKXKIJmZtauX2EN1f41dIQa/6WjML5Tldn2pKQywd1CRB23BDIxS5JvGCXQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W22A2wKL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A6C606A332
	for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 11:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A6C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W22A2wKL
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c56dbc6da9so107786e87.3
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 03:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797678480; cv=none;
        d=google.com; s=arc-20260327;
        b=KxmQvb1VasI1LN55KWV6y+dovOUbPRjI9oD3pVo3QaIgNIJbLDFxw4glPF7TjHg0BR
         Qiz2n4CiPZDX9lNRVjqvFrIpLduIAmRKXFwbVBFqIAAEfiPosqwKm+Z085XZLz6jhv9f
         VcTPpz9w/Dg6I9Y73eRIeCaAANWvKXOrzqhjDkCQ6sopOhfHdxyh31B105zIdyjdG2bs
         c6cmp33ySKxN5Vw9XktdqmMfXzWRaTF03AKluZZcdlCbx02TVpaKwjqoMNd4sjjkFXNK
         96+mdM3bAJ4vHwi26ZmZeDwvReLkE6cvz+9VU2PwGsj/Itq5RZTKeyM7T7ZVO9dED8zD
         fiFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        fh=sQD/IlOLefx5BY1TfXIpM89DmtgrmpzErW7P6lfWNQk=;
        b=e6U9Arl94FK3OpOdwa7nBzif4ZJcskqCO8PTFyK98sNFF04HvEehO0ywKeCvnGrqR8
         OvJmpK1Ofkoch4GlxBPh5qmB0p7icaqU4YBzYmVL08rXuHPgtaVLbIEOqnc4/pJRRpNJ
         Mr6OuY9DV7loneCuf0TUcpdYN7tM2jLwzHgaPk1cX3RSO2dRCvhzruTMyk/fN8rFIy17
         2V5OoONVtioKzZr+tlGDozgzYQVYPY0NBRR7F2PHIEGPvQ6DkHc6gHCvrl1SQYICrpMs
         OUVnq2HCW1YebLNCq5D9k0u/8lrPMWr3WWvE/r2skLGBCY+AuyJ9nPs3+2+tKyQ3bJwh
         kyEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797678480; x=1798283280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        b=W22A2wKL7IpBHdoA55Nqces+gIxUJqbiJp+EYIOuGVy2KwZD1OFBvX0BfuJlU+Y92k
         p9qmMN28xjc0ac12bhWHQfM/3rBF+670H7l3xDIiEfV/TWoFcWajVb0axFWKoqTLUka7
         Dgc/PFcxMHnqz1z4W7uXHoS8+M8rQkWUJGcJWLHT3g8vad4qen8kmY1Y4qoD9v2lW34G
         LRbPXLx4EnccEW3rIQoC8k+GM8CsL/n6ueTs09otF0riUXZpxv+is0kipA0hNkDqR4Wg
         13E9QeHOZDdjVjedtc85RB5by6E7emydwSb11xAfQzjkrgEYNqbtPOoMnqHx/fMWQcuQ
         ZGeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678480; x=1798283280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        b=ZjpDJogjNQU/68t7mVDBJQwzdh+AaWaUajWljp5koyAnTHh3+g2VXMXoA2e9DIsFvk
         xSmft/4x+d9opRkW/jVhL1jLxg1+tNCilOXtubcQ8XpaXxZapdpzTst9AijGROTokcuF
         S22dTM+33F+GunHZVrrqClpYJ1trEKcy7WZi8fb+ZzVKkLfr9L+gNHglDA0T4LrMrTMl
         kZPZhfSwOJmk6wk+kAJy433bKbdDlCWJwlL9umQmY8NvRHm7NVCQ/qLKphzrNNg8wR17
         OxFSiWdDGsGrS8HofEyIq1Gn0npibUzUZ3YLNBzAIIDoV5FZ0qfaqaJsgZSAXaHzJ18Z
         UaBQ==
X-Forwarded-Encrypted: i=1; AL+hErEDH7edeqwLir+yMEGHxT/5TGkv6rH3GeqcU3H2ubmz73ar20jPNyeJJrNrZRCsy5xp/NJo5zjq1YwuayXBxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFp+vaHSjXX10p2PxjW3F7Y94yARFSaLdQkdua4WU5sLlsc3to8
	X086Reure9v9mUnE0rbi+/MIClAa54WrHRXzLZBVvY979L4raRrt7V/aC6JBHFRQEiv919taUIe
	am6Y+TsVHkogtNO/nXmNdO7I14BGNb7I=
X-Gm-Gg: AZFdTZdiYnkhdcqmhLGtkr5gVDo6pfT8/jwrS8R866lpJiDXXFA70RuSuxWYvrp+UoX
	STr9lYh1Ny4RM9EksTTo/CnKsqDpQtyMqipd7ZlXxyuEKQNDqtOqdKU26IvmY0XXd4dJ9uxNm2X
	f0WpYOv9M8MlfYIQAw4LHrwN3areIqUDVuUOOtOTorqumNNNL/dKmrOFasCVmO1g9cebG1dM2Ob
	i11vmYyzmTXWVJq/ujDuR8pdL6Zb+QPtIPeezON05NOL8IKP3s8yywWt4kGdqE8I0G0N/Xgr54P
	p0Dsdb8PWXSkz6t4MIxvznQdaPKpMYTK8jHRFnow4OGzRO4RHZggdikq6bazoK3L0GQNU2rKDrp
	FwmIRxF6oEoEU8ZnTOtaUVvHlBZ6JaWchCxy2RZpweZAiTxxMDbpeOS5n4P2XnfH3BzKBJsMYg1
	Y7Id8h2NxnpYcuqNyeRtNn0c51zITNjisxQpmjNgisL2bowsmV7ZnMyW8NWZA3Sz0Q7wpKOl/ta
	0YTThlqCMr1m7EZrO0sQqLbQmdJWHKg2Wzc+sqKV0T3cJ8Uz+lGrw3zmP9BqTUjnxkDf30K9od3
	aXb2IrSCd966Pn50Doc=
X-Received: by 2002:a05:6512:220e:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5808df110mr329998e87.2.1797678480018; Sat, 19 Dec 2026
 03:08:00 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com>
In-Reply-To: <CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 12:07:48 +0100
X-Gm-Features: Aa3M54pM8kkIlH85s38W04QaSFv41GDOR9tOKNPLUMQx5__c0Ad2DoZoTWU0T_U
Message-ID: <CANiq72=5qMr=q4vs=sjN_Xg6rwgr4sY2e=RXQG50htpLESJSDw@mail.gmail.com>
Subject: Re: [PATCH] rust: alloc: align zero-sized allocations to Allocator::MIN_ALIGN
To: Nicolas Ceron <nicocerond@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:06=E2=80=AFAM Nicolas Ceron <nicocerond@gmail.com=
> wrote:
>
> Fixes: 1b1a946dc2b5 ("rust: alloc: specify the minimum alignment of
> each allocator")
> Closes: https://github.com/Rust-for-Linux/linux/issues/1277

When fixing an issue reported by someone else in public, please add a
Reported-by tag if possible:

  https://docs.kernel.org/process/submitting-patches.html#using-reported-by=
-tested-by-reviewed-by-suggested-by-and-fixes

e.g.

  Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Also please consider if this would need Cc: stable as well.

By the way, the patch seems to be wrapped -- I recommend using `git
send-email` or `b4` for sending the patches to avoid those issues.

Finally, please use `git format-patch --base` to specify the base when
you create the patch.

Thanks!

Cheers,
Miguel
