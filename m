Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026462;
	b=Pr8apsnnROUCLvXz32QAGr5Uzq4TU+JOZP2CrWbyg4GMbvY1dJePykc9ssANqReohac5
	 LDwf2mRGmzzZz+kGRPPG39XZ3XEgJ5I7AMvRIp4OrJnu4VPi4s0loE42cnwcvD97kiL5M
	 oXojsPlpsyZkseuY0lCVqxl56YpzkL+OcVNlY1XptGzAWizA9+6kmdv1Ghgb/gToktd69
	 RiE1b9Ezq81VD0m8k7DddUUgVF3m6HEJ8Xw04vNx5qCxEkjs6FEc2hhEZYm+jYfSliY23
	 q2p0AyFHVbNONDqYJGaRud7n2A7KU8SHWDkxkK1FRNaeDAEkTs1trNKjC3/Gh78sclQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
	b=Twi0jTHUSr3lD6gZvQXaBinIODHnHrOp1SJAqadtsWafYPSZfO74DVNJ5SDDg+j6aD7q
	 C47iqn5mjo6c8wz1/QDowFp7VMKl0jC/xX/5cKNp7Yb3+tAbnEKT8hYnq1NUtwTVq70a7
	 znXvjRZATKwwtzdkJLk4iGzgCwWTh6QXl7KmpL8fShzJiMUSwgxTmD5Hrq9dISXnqFmln
	 cIszBPqjhlDgYD8oD87IP0EFu78y7xVwLBkHVDWZsTTkbmhFFj1rNZg1tqNJ3ZUDm9CRH
	 4AhUNf/YVHxlLjlFVm4cTur2FXe3YUoOv36WEa6Q9WUWlfqQsATcSymtJTnLmNJSs5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNTMTPgh;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C9F606A31C
	for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 08:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C9F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nNTMTPgh
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949664ee41cso1067043085a.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 00:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796026459; x=1796631259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
        b=nNTMTPgh5FRZUNugn7v5Gq7dDfC4Q38GqZk7mobMVbMg/vI7spJchdFEyrqcS/ftjf
         rmFRFf9r+SDRTEjRahhr0O2fA/UzkVD3NI2qftgRbcd8oHVjt+iYsyc0sOuXk0R6t+48
         eE9kIeFkxGUF0u9D+nSenq5EhKq/5FQAAUmHS0tEERsxhPtiBdbQiV1uljUNBduJ4lsu
         UelbYXIo/0tHhcZgtTN9XRXNxeozvxaNjDGvanG+45fKPYkeFHJLe4U5o8j6xOwihJFo
         uYp7vHA+ooTp9oyrHg8+GzWWZfXS1men1a/vE06iRpCwSdDv+kQenVk3oMoAVnxeIFaW
         Cw4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026459; x=1796631259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqubnblqKH4vxnVwnYm2rRYVXauPbMNfUXD7kaW6WCM=;
        b=i7aFFY58g3h9NpmPdUzBGgppRd+sl7WZfe8HIUnBZzx33iTUCkZhbqGJSOdzQsU1Gd
         lngW712y9HOX3a6i9QqbRQO5BPo+z4qdYzwpxmimiolmaofO5zs0C1e/I+yJNafdwN56
         hhXvwdxLDMx02iu0ME05wV3CfTYaBeEjAroEjS5Bxe35I1NF7TC4JGiDgReQS75Y1ZDu
         Gkn1YEIYkFPnmmg6/NktvUCU0sR8TD0m29aX5b3Zm9+CaKkx8cwkI5NxFHEP6SmJcR4J
         0gkwFAueqDBGN6vxvkU3u2Qg/UexIErDUrID9oqkppHO50IF7CSkAiP8g2n+TmJPWU9+
         ekkA==
X-Gm-Message-State: APuU4Z9p8jjwdVKSywvQ0AW/3W9VaQ83wgzPKpOESYo6ymniwIeawjBV
	28qFrkyCTsvDLcxa2Ec5NfjNP6IY3WH0sRfTg7jWqZaE5u+h9RH9feWf5kNWykh8
X-Gm-Gg: AZFdTZcxSJrruItSydVBRjpLDzQuiCtyvFQofRdPio4p5DrgL6o7esbhqeksONjSV7D
	VBjCAtTDZ/khhE73D/u5NGN+y0zHIUapq5AGaONRUAqDBTfZu+5x+UUO0ItoW8eAMLzOqQGYw1M
	66pyRbwwra873JPB/MBdqO5XVODSirzzrlFXaW1WC34vUCRDop3ZcyfTAMcsfmnBi4qDCKuw0R6
	ou+PjsCEmLD5j8nr941HGfTgm5jLPTjzT7VFfBbe3DWVW0/dyky2UUuK/XdWArM0o7yOxZZvghH
	N61yULETHmI2NBjndAWM1Yp/xO1psWShrqwZtsUpYdtOTcHpMaAeaCi8f3nPe80Souk/RrC9CPN
	jswPR7TZwo0UVOGPiF2nOF4ZTw6mKUn8zprZzX2iVF7OvN8Utk9at4lp3ZGWI6iAsbdDb+v7Cz6
	D7eU8WUdW9gCNpiqOxHees8Xxj0LXICN7hPvtAJ0wvYBzBQcQ/HoPQK76Z+nBw+qKS7CeXK09ww
	xplEMt2zVB5FQAP6Re9QqUkSP96rI09jQEo/gXer4CtLuE7dh4Mdvj0uVTlKGAHpFS9uZHbaVow
	sjbt2UqyiB4DSW/3BE9HweJtSBFqCKKtR0n9MbsC52NvhryHN/XgzOQUHT9ZKLMt5E7ZDfSwGAq
	2ar4wYyoNILRs+NMXbiM7c1wFNcMgudA24jjtVsgyWMWl9dnO9kktDm7IfI9L5EYfEN8=
X-Received: by 2002:a05:620a:4446:b0:949:6574:f367 with SMTP id af79cd13be357-949bac8c5a9mr5875759985a.80.1796026458787;
        Mon, 30 Nov 2026 00:14:18 -0800 (PST)
Received: from ArchDesktop.local (w-md-584f3aa9d2-143172-1.tingfiber.com. [64.98.249.166])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2457456485a.40.2026.11.30.00.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:14:18 -0800 (PST)
From: Boming Kong <michaelkongboming@gmail.com>
To: rust-for-linux@vger.kernel.org
Cc: Boming Kong <michaelkongboming@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	driver-core@lists.linux.dev
Subject: [RFC PATCH 0/2] rust: Add compile-time overlap checking for bitfield! and register!
Date: Mon, 30 Nov 2026 03:13:56 -0500
Message-ID: <20261130081359.158313-1-michaelkongboming@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This RFC proposes adding optional compile-time overlap checking for
bitfield! and register! to reject overlapping fields.

Currently, register! does not check whether user-defined bitfield
overlap. Accidental overlaps may lead to unintended modification of
other fields and introduce driver bugs. For example:

register! {
    base: Region<0x1000>;
    pub CONFIG(u32) @ 0x100 {
        7:0 mode;
        11:4 index;
    }
}

Modifying either field may unintentionally affect the other, as they
share bits 7:4.

I propose adding optional overlap checking to bitfield! and enabling
it by default in register!, while keeping it disabled by default in
bitfield!. Users can explicitly enable or disable the check like:


// This code will not compile
register! {
    base: Region<0x1000>;
    pub CONFIG(u32, overlap=false) @ 0x100 {
        7:0 mode;
        11:4 index;
    }
}

The validation would reuse the existing field masks and be performed
entirely at compile time, introducing no runtime overhead.

Although some hardware registers intentionally provide multiple
interpretations of the same register, these could be represented
using register aliases. Mixing different interpretations within a
single register definition may make the code more error-prone.

Do you think this is a useful feature to add?

Prior discussion:
Overlapping fields were previously discussed and confirmed to be an
intentional feature [1]. This proposal preserves that functionality
while allowing accidental overlaps to be detected if user request for
overlapping check.

[1] https://lkml.iu.edu/hypermail/linux/kernel/2510.0/05029.html


Boming Kong (2):
  added optional overlap argument for bitfield!
  implemented overlap flag inside register!

 rust/kernel/bitfield.rs    | 26 +++++++++++++++++++++++---
 rust/macros/io/register.rs | 24 +++++++++++++++++-------
 2 files changed, 40 insertions(+), 10 deletions(-)

-- 
2.56.1

