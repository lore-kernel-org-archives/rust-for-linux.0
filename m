Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134990;
	b=QMqleSuq4BT2p5u740juTrmw1b0v+tnrLztV3tymdo0RFC1LZqb/MVLYvwbvC+/9LHSu
	 KJU2e3mcP4o/HQTG+DxxZiXXhv08er1B4IuxLxJ98rL82vQNjoFbk/qr1oJt5Zgb85bZm
	 dDKO9DYJ79NREJtJbJkbteW8Uhnxmx0bisWKufTVI6lJkdL3MDvQcWMzNJKmHwB0AXp+Y
	 dOFTorUGmILB/u3f2iMz8aLYd/TvKo4Cjw+oib1YR45uUbvD47aKORUxYEVCHeWUbA7HY
	 0U/Wpcb+bLGAg+AKIMUhmNoaSk56rkasqHEKrjc8rk4ymvoTnMTQCu/MAf2CcaTylQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
	b=ifW0K9Ob+7AImyqcGxVvwMHDJJ6jiqQT8p0Uhbh/wICHwoXRaUYiqHge2EDUQJ/2/k2/
	 N6wqgxQD4mPzKEShq5PGBOfV17ZiPNkzgque/0wz648/ese3X5IsIXyRgwIuf74gUpCjX
	 fDYmvIRWObMgM3Ac4nEun8+pShcupYzMYETBr22mDN30C2j4N8B85MKL/K3VL623xh0ax
	 jE7+LIBJGU224SjnY1xvmtyW1sbjMoZTFPaBFCDNhce8Gf452Q8GH+84050ToBQJtO1C3
	 9B0FtvSrkakVtpjPjZ1MWNpzG7oJpp/AQTQzsqKCaCrRby8zyAEDi/qMuzs7AxyEXcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqd0cNTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB2E606A33A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 14:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB2E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqd0cNTe
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so228870e87.3
        for <rust-for-linux@vger.kernel.org>; Tue, 01 Dec 2026 06:23:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134988; cv=none;
        d=google.com; s=arc-20260327;
        b=rITwtRHljQI3m5Y7C+lYlC859CpWtG4VwAge36jsgvq5VVKWpxOz4x9md14SQYkJzt
         ZMb2dzvccyxcfCIeKion9hup9P9YWTiySUl272flrsE+tPiy5XgKl799NHFn9cYXJ+XN
         ivL7VCPXrGhawc4R9OdfA2/d8S5HAMX4CqIHZOc3rHV3MLtwTMipKNtiRUmCgeHFyXhh
         E0YgisrkLRPu1gUeYTkR55K8DPOYDbvUP7kBChcnNDvHzZDu+dzH5Tsb1VQrSlgeXauS
         pL/P4xT/rLgHEo/tdyzBe1WQGZkBO012H+h13TniUnBRrKIy9VqcMa2NPFV+5mwcRNAt
         yHaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        fh=tQOVGAoc7Uo2Edcm39rtzvDSocF+F7NLGfQkVIhij8M=;
        b=JY2sJsrMhddWCgpCCGb1FTYyyRxzYutP1lNL8i3rFlhs9lVgmGgvXeF83xGQJV9baz
         xbAbep41p4Th9OBhY9Llo9fyJG9KPWqCbtaHN4xxtotFyH8/WFQ8vz7uF5dOQFkJVEfs
         VpktqNG6/wPFzd7ZRieU6np/ZLL3YyUbTAt9dbCpN69EkNcI5WFNJdCjXFI7cxmT1czi
         1mtI07zoDoH4BD+nWTEFJbof+9scxOQqM6tq6V60IYqZajz9jU0+4QZdUlvP7kFHn6Dc
         Evi5ycTMl0RhnGJ37rmmYSZYcuByOL+2AYBUSLSUnJuqbrqE3yOe2A7r/npbNIrwVP7i
         FXiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134988; x=1796739788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        b=rqd0cNTe6eMJq4sQ5cRJsn6PFL1NL1ehlkZZbHe4tx70rhco7144doru4ZQFXQJ5Ik
         zHTXBstMpsqDVnumxV3htrnSDqTY+mfPShaO61Q/SFk3mos3fuwjFjHxj0BcIrXO1wHP
         0BuegTHfrbm7GFEq+EMDU7OHm45MGqVAKgjWRKZeq/KzkVNGBsuRKuad02vHyoOg3O28
         vYm78o63TTFRSnub7pDnc+xOODrLB0ZfonEI1sUGqnkKBty4KyuDcigcH1EM3Ia3Uaba
         SFl1tcLqQpJAav8AM54M+DoRKGDfa8ATqHZUHN0PwmKdpjWjuC7FydinTgvJPX19Tite
         QIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134988; x=1796739788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        b=iXI43uT3afBgsl3pvqVu4VToIecJcKfW7Zubo5h5TlxQCYIg4iD0pSTvZwDDsvQSQ6
         /rzcpnjCdE3O+cK7w0x7d+/i1t6sGoxS3GIbdG6pLA5pAxdnscTVm5dAF60I7rHTM9s0
         pwVwq2WaCSs5GjIlqd2N8no485obxAq9bAxMObG8JSxbl2IdxFQH2q1b065pfgYsM6lq
         hgndsi4/s85zc/sJkEiPkm7WiMrs0Ndl386lGictVrCikF0TDNXHlsC/8pPZO3vOWQQ3
         rxlEkMOHTJWG8UqypNr/gABePrB3hMEwFyAfoFC1dNX0hyu8TKba2UyZv8bol2AF2ylP
         4CfA==
X-Forwarded-Encrypted: i=1; AL+hErFLx4IwFSTe0KjzyTDqkY1qBWMRLHMernuCOzZpZqWZTp/z5maODz9Ab4Wi7BnNFRqxl5Y7oPuk+RagMr7AHw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8kcmP0FQ80djIOFgEi//yJgaPwINABPZ+qnZNUv8fRxNx5TYNy
	nS+B3Qf5liikze2WCGPdef/TC1lU4L/WvQSWtY+AvtaziJQ8mei2dG5gtXBHOj2JzK6/WQxhWQF
	8E7HOy55j2knxJ1rC1DpROE7RsVnYwE8=
X-Gm-Gg: AZFdTZc/abdk+LzpdWZ9wyadOOhgrsJ9kKShHHY+ngH8MfyPZ3KKNjUCn0bSWTDhm2t
	YNnEB5hWKQoz0bcC6IgBQIenUuVfWF+aHq0IG95uh2iVvYiA5qLK0Hw3B4NYTEu28WwPMrDNCeo
	5SdL3CWdJkume7QuxnxvKPijlGesZWVd6SIPp+4vBuuRtizu5HKNdjx4ljXROVd6cvdsKe5N6YI
	Qz/V5TkrP7tCP6ErrFKCyIrGHhUtctlhEIhEUcpM4Six/LE0AK8Z7iwyvNPM6rfy+sgQNmIGxEw
	mLdCdOfKTiPiug0tJ+KhpEzoUfDG3sMdL+OsisgCBPQ9/yqR07PpBXN7qanr2ERltpGxV9wGXCx
	BGwzBdaYeshY65TLBXjGbAu0nTF0yxXlNWeijywOfmxsktVOHhOf9BnG/DqimJ/XZD+9ECb5WfP
	n6UsCiMut2BryWtu46vqy+9phBeTdhDfe9cnVvSS4bYP3g3NInbwI2rVBReeVbqhOr9VNiGY0G0
	CfT5uHx0U8A84NPTbiS2BVapbpUqbLEhfhVnXZew34cTfmES7icvjbNFKdRcdQhLrScr2Qo7NfB
	VjxzEKBiweBpywC2Rg==
X-Received: by 2002:a05:6512:6c3:b0:5c1:4a47:b86b with SMTP id
 2adb3069b0e04-5c1bc785b7amr13058441e87.3.1796134987870; Tue, 01 Dec 2026
 06:23:07 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121131618.909529-1-jfern@kernel.org> <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
In-Reply-To: <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 15:22:53 +0100
X-Gm-Features: Aa3M54oUS9zHRwM7-nbh440E5w27u5ME5A5moiiSqMUR-RmCDuKYfP17552KakA
Message-ID: <CANiq72ktP3udQxB9n4fqNqXDwAEQdgc9iwfMmo1S=rxKNSVzkg@mail.gmail.com>
Subject: Re: [PATCH] rust: rbtree: remove redundant comparison in find_best_match
To: Gary Guo <gary@garyguo.net>
Cc: Joel Fernandes <jfern@kernel.org>, linux-kernel@vger.kernel.org, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:46=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Can you put an one line summary of the above as comment in the code?

+1, I also suggested adding a comment when I mentioned the patch to Alice.

Cheers,
Miguel
