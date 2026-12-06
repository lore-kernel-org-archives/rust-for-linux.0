Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565689;
	b=SNKZswzlikSjKmGjFRxtkQjD1/SrgRa6vdeQDCZrbpFCSrJxkYHroeDIpqmFYTnJfTPJ
	 3oofFoUMHI0L3HiQJiUHMTBmjJoN+vh5gqlWC1BBcyIuND9EnIVvAhZeTM0PHZizW9t5x
	 MeAEzXiAmwlMSTUS+ZmcUFXAfeS1Dk7LragPU0WTCbgQrafuiaSSA6LfFXXve6MqSiKad
	 bNafd8p4HEALa5hPW/5RPM9YPvry20snLh2EUJJX78lvmUwQbEq2r/mBD8ueLXl5I6Hhn
	 df4BNgLZKMyjlE7aQ0BRo9XvRfEfHN9xtddu5fLAqtdsDKMzTCmMe+kf4XqFGJP1mTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
	b=FqpqNoa7zNCeXBM7otRavbq9k1YaA3/k78RaId+lxp92nBsDe3v7NwMmeZ7PTXqfO+/C
	 FYVhgrVADTj9jqbM0xybf7Ps7PRfnuSDpqRpsjRixaBW4dhqlym7KTyBqDwH9L8HvtiUS
	 bs+WzEx5jffA6kZiyJpd6wKvrt/5WGCb7g2EBehisVQLOOBisaeUXYY4BBnrYT9B0m75J
	 1AMQkZT5qYBJmigneq/Pq1w5KhK1VUL5RLGxmtbG43IJflbMXsglz1Sb5B+tjFnPQ0tIS
	 qGXFsfYGFv2HtUYp0ndJhx4Zb/aZMzSP0wBXYMSf1lm37N3WxCsxX9t1unSz1wl5V+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0363606A322
	for <rust-for-linux@vger.kernel.org>; Sun,  6 Dec 2026 14:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0363606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff621d0c8so2315151fa.2
        for <rust-for-linux@vger.kernel.org>; Sun, 06 Dec 2026 06:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565687; cv=none;
        d=google.com; s=arc-20260327;
        b=eI66Ya0r6uAenZarj8efbkbvbss/sotMTYED8x5UrL1GUKBgI/6gScY0GfsFyt+j4+
         ZvmEW4gDi7eWGzaBvNW7ZvecAAXnUWB8VPX8GBXpIDlgOx51tqwVTgI1e0kbG/WnNfg7
         CzYPtO0RyxcWj6Cf2OE+eFxd21/mlSMeu5jArA/KZwmJkk4rhW19Wl8W09ussuRrgn2s
         fMnyt66oiy6CmjN6N9xVBIz/3nxKKIuLBFZYWX1nzeB4ATnWpTj0AcxfQSqXmZoC5/hZ
         upJGWV9YcKtI7BgTq5g+jb5pvKonn4imLIMvyWo0uWSotTFPfe9Sq3xguDKQNgqf1RRi
         JLqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        fh=C/EZm4HW2/daH6CZ8huDwWtj6roAU1wxtQKSGzg18bg=;
        b=Hp+Ua/Lj/dxfF2T7iAekCVFz8cfghHCFLktIxgQChOfLLOgmZo/ER9OPHY89YJ9HDP
         82gmnml6NKn7/ZEi10qDYogZEVG9ruIpiWEnSCfKLUKGCYmHakFIpKETuhLF57nfTtUV
         6xypWJ6tvBO7XgUlrXh1gWEQfAIp+aQ0brocVqupf5L62sx2xZ1xTLFKGUcxGJT9kISY
         uUP+i77QOg7OSwQNJzoCtRjBFy8SEpZj+9QYHDnY+ew1u2EvL37/jFUoGCYuEtKDkrTr
         GVt4UQzWLyyI3npM3goxweM8WGhOg3wPgtlhA8W8VDQrUGuD//Fbpeyrg1FSnXYrym0+
         A+pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565687; x=1797170487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=LBTjoMW95KoRfX6eJ4Vd3KgcN3klDFW0Gtg54r0hkS3JpYegn2Zzpn8XYmK4p+CF3S
         lv5xKrpQ9o/8FV1W62t/5g0Qk2u3b7dHEVpa10yAWwXnFsbiGgeucwiuh0mbelH33T0g
         P7i1GqxVqZXAtPSzVRRgZ9I0/rYILKx2sdndmBNfuSAKUvjmngaS+fTPNhA6Kzpcj3Q8
         8vdpJ9f0jNGVvIGipydmUazsdN7dIupqtmEynKTkJaZ5UwqiDtql9YsPL2gRkVPUoR6g
         HtXRUSLykqTyPRP71irbdMygTx2YSsl7k7PKk5/jUyA2p3JguCyjme8Mk0ssV1HKy8cT
         ZhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565687; x=1797170487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=tqADVu+ZYr3nNaD9w2tAJgpVZAw/onzXzVLBufy+K7nNTbW3EeoU3ZdmE6JMgGmuFc
         iooV7I0UEYHQRR6xe0stj38ZVgOwYFHLsjwpUwwUni4gXhfLdd5m0ex0wJ6tZL0zto32
         w7CCDkO0OzI9Cqnk5K8HiHID7cIwacRa0XgW9J4NZ1gSFS8I7NBi9BxegIuwAdUBZlH0
         R8qNP+PgvUWGx/cSDMn0OqU8tTrfCKLhkghorSPn9R5WLZ0C967v1p3jg2Ug8pAiVtUQ
         fqgUXaI5XTlwGh9FrXGM6jWlM/MoDZPy4dUZImNHpgRJG6T9Qv0fIU7B79omicssZG5L
         e2zA==
X-Forwarded-Encrypted: i=1; AL+hErFT/YIE5BOGWuE0qz/02uCjZ+0kkMU9J9c8Ju/YC+cyQtlT5jOtj/Oe6pv6z/+YenqbgiPrCtarrL6poCX1LQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4T1LlQQRbp9pnWjhnIBtUV6A6ZayEfcxTkAA5+HpA7eOqHgWZ
	KoPp5i+N1g4tBDNpLkboXlBA+NUew5EgKdNOMsS+jnOmr6vqZAuCgJevhIwmwq2081BBj5lvgpE
	0cGR0hhF8YyaiRbeTlqjwsJsM3qtYjaQ=
X-Gm-Gg: AZFdTZehXzUeiow94gp/Zsk69tB8PA8tiVDqxqRFzEy1CzbTni2fuyRrnm0yTAO/UNA
	xrdqZFx7c09q3b6Lv6+uPcs5p3wWhPavllGUFyir7KTsVsgPO1CTMZq1GqZxTAv+0TG5Asv4H36
	Kil0Ky7F2yAPhRqocR9P6EP20V1xDLQN/EbW0ngmo/rqNHsr/ESXEdQRpZIbXID8hk8p1bvVwCR
	IKNaJD+yykOrx7h8+GcBjYpe7jb3sL9rDsae/XZK7kDkK7AfA+HfXTotfZ58yzIOA82gkc46Yad
	n9zYg1O6OZiNMtOTpx28+evyS+abFvELeOyt1WTAxTyRRH3qbF1yGh+YB1k35xC9mrEzdRJ68Ma
	Y3U5ZoIluKIQ+GPozHEWTPBmk5Bwhx+5SQ8iJxsXTQQGMRCfsRpRZuevl1R1YHBVupTt4Ec/Mn+
	691vFi906gFUyO0JRVwTsFxGoN/YAswED3PYEAQ9cFnLLMjtL1cTpGu3mYMDgCQqlRnDBO99t7g
	Zzsy1vyUMzuLGNDtvfjjAFwhrc/W6pfB/vNYlMXQ0wNoiCvIwDRVRO/DHqNzXroRt67s2/Y
X-Received: by 2002:a05:6512:3619:b0:5c3:9015:7726 with SMTP id
 2adb3069b0e04-5c390157815mr722075e87.1.1796565686627; Sun, 06 Dec 2026
 06:01:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d@eucas1p1.samsung.com>
 <20261203104241.101453-1-yusq77@gmail.com> <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
In-Reply-To: <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 6 Dec 2026 15:01:14 +0100
X-Gm-Features: Aa3M54qoZCwov9zVE2OFi9dGcuBq2oP38_Bbb-cirFT4bxK3SdSQnpSiCuDkjz8
Message-ID: <CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=SSc1hkxJypQ@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Franklin-Qi <yusq77@gmail.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:19=E2=80=AFAM Michal Wilczynski
<m.wilczynski@samsung.com> wrote:
>
> I don't think this needs Cc: stable, as there are no in-tree users.

Yeah, it is not a big worry, but in general, we do our best to
backport soundness issues where possible/reasonable:

  https://lore.kernel.org/rust-for-linux/20261020163358.176088-1-ojeda@kern=
el.org/

Cheers,
Miguel
