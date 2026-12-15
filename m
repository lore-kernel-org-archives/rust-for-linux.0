Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345155;
	b=FYuq6N8b1UTTN6qXh1iUkeEGtQS9Ivy82SPBhYNApVuIhCHDE2gtl7ZSEwHXVg5VWLKO
	 ABrVd52IRLzBmvcVXeZB8zDVsG39ANC4KBQE9Tt1ss6Xr+5JxrDxyQu6+nk2tnIIqIJio
	 8sj2NoD7utqWJCsfw0g1Ad+RYtVCzIAp4r06me6w22Df/rjJKY2FGGfMEl35GTPTHykp1
	 q6iCoc0xPVKKtny0DAn0C7hn0atIbUFlkvkapR/GtIzCXNOWXUYJgjFgJdKrED9IfeeTQ
	 J+HGps2DxbhjHeK80x5mBydhHtoW4kREwmxpfb9Uj9DcF1IfTE/6t3xqA4uX4NtQUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
	b=2Ih18LLGWRc969GeEvmiKfstOTvkx8oDYs6p8aB9q8gZC1rj7qpaxEg6dIO0c6fGl/p4
	 q4B0rB4ykKqqCSFSHS0YF8jQw8SG7PRXs6r7/sTxrbs2NnPVthVOuOnF03klYvq2kKkNJ
	 RdqOd1d2OlDi6sxLYmRZ6/JHzivfDHaOyI3BRSZ+N9mY3aagyCFMKw2al81kFp2P52oNy
	 wDT1FW8o6lHqyvopFwPX8maufezuLiMtsi68DfV+kL/3muzrKhWevy7am83vM81KCH+9e
	 HllZA+lpggx7BJnEZo5EPs65N27xIEp3u2NaTG/wEIYKOlPgyMxki+X4y221ellcZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ij22WZ9E;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177AF606A322
	for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 14:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177AF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ij22WZ9E
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bca7de6f4dso7035435e9.3
        for <rust-for-linux@vger.kernel.org>; Tue, 15 Dec 2026 06:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797345153; x=1797949953; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
        b=ij22WZ9EPGf5uy/NIyNP7cPepkyewas7c2pjTkQ+At5pMyEED0O1ke8Legf+ApHEDl
         2/eMZgQtIIqCFBsabkTAocTnjcVtji9G7SSFumQY5VEo0JdpPXEcu6G7MlygY0JzmWAr
         Kk6wCozeFRby9baSmeTVGlzf1H4W7kXBtMV4CVlwIsQK3s9J5gDeTsZsUGf7VD6i4/bk
         0R3cQV6hZg2JpnL+yPmL4F5irB0ESx2Gu9rFQPqeaiMxrOzPCoCl7LY564QiZU/v4IgV
         VY23nnQBQe//boMjqep7H7wMumOmi7Kdr6z8FlPz95mZ1PSwGNxE5WwbrLDQ4/Q60kja
         UqAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345153; x=1797949953;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5lx4o13KjaYOxPTCSdEYgX+NVhZH3RP+AKGVM1b7Ew=;
        b=HMzMmCwiG9+VzGg1cwFzrPhQGnAv1Bt2wX3aqJI9hglInZaoc7KfRnsvqvWDPoLOlX
         Z8nSqpHOza3nhzjKxEC84VHihNbmmVqX6QTHDE903u9ARze9gfVVmIrXmk4pxeOf3Rth
         xgwchveoouKYo8ux9dib/pNFo2x0oLTxiDrN3W7EzDCkErYX0lgjYZLxSkoesrGfvgd0
         GUJq2Acc928M55mK6ezIP+JomyPyQ4m64V10Pqzpqf3KK/cQJrx/ZQifLn/bwud+s1cy
         gGLVR/VBgldQl1KmGUYfGTurt67htebIpjx4FVmnUyYOEmNNSFNcAj3TpRWlaQmuS7fF
         ZWZw==
X-Forwarded-Encrypted: i=1; AL+hErE7wvS4x1RSuVQKh6tKErsfeaROa5OyrOZGNlu+bkl2As0tLM1mf0Hg3EhQs/HEPg54/fpJ2iToj1ADNGxlyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDxsNm7bDaXdpREtjvbrKd7oR/qUUTVC+DiDB85Ybq5oOcXbhy
	QqwKJ97nhgMavGU13udin3VHvryc38iJEX9/KlZzfyIdXf1X5+JklaBS8/uTkdA+zS/1g4eh1eI
	MjoFer7aDoop9S96hiQ==
X-Received: from wmsz2.prod.google.com ([2002:a05:600c:c162:b0:4bc:29a6:a929])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:524e:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd8ecf5692mr31183685e9.24.1797345153273;
 Tue, 15 Dec 2026 06:32:33 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:23 +0000
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAHhPIWsC/x3MQQqAIBBA0avIrBNSSK2rRIvUsYbAQkEC8e5Jy
 7f4v0LGRJhhYRUSFsp0xw4xMHDnHg/k5LtBjlIJKSZuKXpM/CoFHVdOmNloa4PT0JMnYaD3361 bax8FZk9zXgAAAA==
X-Change-Id: 20261215-binder-kvvec-6c18987bbfc7
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=885; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=M6eqoxSRHoyKBUnxLGvPRCg9721tor930eOJZZ6yOOg=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU9+dJ2A37wFhClTSMyMNXuAWpuDBwIJjGfqJ
 dzkVmufNVCJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFPfgAKCRAEWL7uWMY5
 RskeEACcCob2KNJuNj4VSnHzDWUZcPqgkLqR6+REyVOQEBVzq2Fs5lbWEfO24D7t3WHJgqw3cXT
 DWtoXgkEtPNnyL13hpobuq7QaUvCtt9uwYo/tzvZzGmAu7D0+nSRXxLelCets8nSPS5UG9XHAzr
 Xu2ZQvTnRx9uIWOoY8BKLD/C125/qNNr76CNjZOL9itA4M0wBPS30cB/aNPBkgbeJvNnFTk7Wrq
 Cl8C06oS7GXnLAvdqzKqSnmLuYO8xRR5kSMOzqJDZcQclNuoOeeHcWk5UP/i3i39BcnDzC8YnYB
 6rllGVceuwRKe0Quc8jUQdP9EQcUNzGA1IMF+BmXJv1nWAbKb3IO8jfGRfRDjzoZcMVY05O7i06
 06zpFeuSD3z+2FWWIMUR7ZchnQQDL01TlVlM28jJl03dgetNThoCZOGxgv8Jte4v+JpqSfkLXZv
 ZjckLCxzbBTs7dXQJfcgCy0A3b/cEIpj/ibADHmN+gqyEXat4JsC10sqHOAIFnL7T1bj4KWbOCZ
 DezHp3wwwhzncYX6ZFCmFheQ0C1eH44ywtmsPQKBWlx01bDLDkx+yWQq6QkslJ00O0XOG4zoshg
 22r3lTCN9FscFoCO2lsbuVVBgI+OFQrC5fhvCMyECIFDuHoPLy5e/r5vjExwiXLH16+k2T/PsSC lQcaUAVj6QHDfSg==
X-Mailer: b4 0.14.3
Message-ID: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
Subject: [PATCH 0/3] rust_binder: don't use kmalloc() for userspace-sized allocations
From: Alice Ryhl <aliceryhl@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

This series switches the remaining userspace-sized `KVec` allocations in
Rust Binder to `KVVec` so large allocations can fall back to vmalloc
instead of failing or triggering `WARN_ON_ONCE` in
`___kmalloc_large_node()`.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (3):
      rust_binder: use KVVec for transaction-bounded vectors
      rust_binder: use KVVec for debug_print() snapshots
      rust_binder: use KVVec for procs in ioctl_freeze()

 drivers/android/binder/allocation.rs |  8 +++----
 drivers/android/binder/process.rs    | 43 +++++++++++++++++++++++-------------
 drivers/android/binder/thread.rs     | 14 ++++++------
 3 files changed, 39 insertions(+), 26 deletions(-)
---
base-commit: 40fd83f626c0b57f5efeca1106e612a72695a3a7
change-id: 20261215-binder-kvvec-6c18987bbfc7

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

