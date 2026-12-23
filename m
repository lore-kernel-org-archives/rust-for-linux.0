Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052746;
	b=kpaSnhuFZa+Dk7l6sX5SWGRHWk/d3Ts0MBKk/4B7hxmQiHoudUFfEj83RwUbuQNWnRtS
	 c2r++FD4I+8qehmL0feLjzMJ5sQkIc6c4jGvtKwnYQDWLUYJjrC/eXSoacGmR9zKt5l1L
	 s9AW3mUj+YKo1oCOMMAqJKdgL0vUhunZIXfT8zxz5BQ5Zw248utCpQmA2D5rzhpEe6bco
	 JI3Fh4cNtKM1ACUPxWmoX0Zn4ZsYgdqEo0g6R/vSIxC9nq8A8rPnY7U0M+gCL24QGQ7W0
	 VWW7k9XEM3mZpq8vYzxJtDmWg02EwjLzn/HGgcNLfZA6GKuLfJmktXcy5+dY8c2TtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:Date;
	bh=ZjHgcUEkh+lSgfD5nwqBbw0HDUAQQCnpk6E3DgKRfY8=;
	b=JtK1srq5uptT6Xt93M79i3CnV/IpsksrfjpYWNJE5dkH3n3ZBjSToFzTmq892XyTi8g2
	 is87l66U8Tc1xS/pT32bBppN/atMcgYQyD0dPZ9yowWaItsuqZcP1vlpu/TecHWRVYRk8
	 M9owiS18mywv4rEIqVdh+ayVEPnyT6TFSy0kwawTwn2vEYQDfVueu5NFIvJeYKesveJRp
	 IPLqNQQ7VYaARP96J5q0JzCFYs6mLPLlDQ3UsYQOCyc2MSK2zxxXxqtqm/i7HLf2SuNyo
	 N9Jw2B1CozBIsNYB3Cb+q0Laxq20xl2xVtWJMGh7BP6C8IxQMLc+KFU897apHinr3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="HR9S6/c7";
	arc=none smtp.remote-ip=91.218.175.69
Received: from out-69.mta0.migadu.com (out-69.mta0.migadu.com [91.218.175.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE8606A333
	for <rust-for-linux@vger.kernel.org>; Wed, 23 Dec 2026 19:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DE8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HR9S6/c7
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=15HOpKOEcKeTbGRsGjshBKqnLHIyLmBZ93F96uZFdHw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798052743; v=1; x=1798657543;
 b=HR9S6/c7IScoH+tbw6vngl32nnor8bw4IamNdk3+1VcSy0yjowDjVjhjjMxUuDIUH9dxN+Kg
 jUreL2/8cnRjmzKZlc9/ASSL2MhQBEx2Az6Q4BfmCT3Mkp5tBeJRnD1DUl/eRLePcp8fWWVOLAp
 RNxiSA+FVrWSb5GWsBHmp+jQ=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 30fe8835a14aa4fd;
	Wed, 23 Dec 2026 19:05:27 +0000
X-Mizu-Trace-ID: 30fe8835a14aa4fd
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 Miguel Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>,
 Andrew Davis <afd@ti.com>, Priya Bala Govindasamy <pgovind2@uci.edu>,
 Nicolás Antinori <nico.antinori.7@gmail.com>
Subject: [GIT PULL] rust-i2c-next for 7.5
Message-ID: <1798052726366.513dea7f90274605b77907918f0a1b6f@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:05:27 +0000

Hi Andi,

Two fixes for this window:

- Removes the last Rust use of bindings::i2c_match_id(), which is
  being removed kernel-wide; switches to i2c_get_match_data() like
  every C driver already does.
- Fixes a refcount underflow / UAF in I2cAdapter::inc_ref() when
  i2c_get_adapter() races a concurrent i2c_del_adapter() and returns
  NULL (found via static analysis, confirmed with a KASAN reproducer).

Merry Christmas and happy new year, if you're taking time off over
the holidays -- no rush on this either way.

Thanks
Igor

The following changes since commit d72f2068d52e58cb0f74326e53c05a5d2f1fa023:

  i2c: piix4: don't register SPDs on the AUX adapter (2026-12-23 13:41:43 +01=
00)

are available in the Git repository at:

  https://github.com/ikrtn/linux.git tags/rust-i2c-for-7.5

for you to fetch changes up to 21a792f2689543ccf766a31c7396c721a99df3a3:

  rust: i2c: fix adapter refcounting during unregistration (2026-12-23 18:51:=
07 +0000)

----------------------------------------------------------------
Andrew Davis (1):
      rust: i2c: Remove use of bindings::i2c_match_id

Priya Bala Govindasamy (1):
      rust: i2c: fix adapter refcounting during unregistration

 rust/kernel/i2c.rs | 57 ++++++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 34 deletions(-)
