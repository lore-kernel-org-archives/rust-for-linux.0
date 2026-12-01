Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098838;
	b=sws8SuSG73LwerZFXDEjVxBseiBnkk6rXioSDVGk76MMbWM9hEaGCt2b4FcExrtZ+ecg
	 W6Uc72TizaiO7KLl6Qc5sNYLpdnaHwVjNXledKi4a7q3RQY12DvgFI7R+lB0v7UTGmWKp
	 Hxhd7k830v+ZRyqmCRXzilViimVG27MaO9Ucqs2gdQRnXUxyM6ZRkIs7eOBWjTJNEFJim
	 xlod2JqqX3BjUU49nK0AVGbPaSCvhWHRsyyiCKXlTRRoK/N1yNvkWsjgy3JrcBtwhKogz
	 ORlkPm7TGCurdqphRBEoqSylqpHUurL5CncYrvvvHSckpORsuRzu1vemkzF2/ngRXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
	b=f517ijnEyuwIgOKmoh9prs7DCzTOP2q521+S05ZeNn6AbEZv9ynJK8qq8EjbQ/Zq2iI7
	 3oTC+i9tPLLK5H+8ld9TJLDtyfhN9oOmgK6XuSFqf7vcMsWimltzCDEVuSih6Z7LyiAtr
	 oLyd3iSUaSY9c0FGl7u/E5OOQ3I1uOrH08IKyM+/jjQ3hNIpEpSzATT0adCP94OV+q/Ko
	 yBe6FKcy0kpBmtPzsoh5Fc48PPWHZi6tAvMPtn4GnarBZuiTFOeIIHe7qQty5WrM+DpAu
	 F4XEltugk78xqLHU01P/VKUK0g37DapJJ44pgI2/E1/9HgBOljWCrxjJybTLTfqBHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2bfp4GV;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D10606A31A
	for <rust-for-linux@vger.kernel.org>; Tue,  1 Dec 2026 04:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2bfp4GV
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ccca948203aso7647827a12.3
        for <rust-for-linux@vger.kernel.org>; Mon, 30 Nov 2026 20:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098838; x=1796703638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=Q2bfp4GVKyONPuoFUuo2xO8bYDHmbVg3VdVnxKVAbAHHeqTGVw2AVaCfSXn0/mk4J9
         PTGfxWnK1EDWDCpoaHS2AnujrBl2Q+PeBeSaHb8Am+nOgl7Bf8VNpISgR/2NRsvjAO3n
         Siuma50KZco0fs68eplbNZEhV2ApqeH/VAl4nCnUyxjw6wR73uwITi2VvNXzqGSwgRSv
         l5wztF08FEDdzUq8+E4SurKWeuvsr9sC153jG+jjog/dHMm607i2kolMX9wqYQA1Vx9t
         8JbGmWsrCDVQRTXG5nLYttdfd1OpCk3opwiVSbDIBo42webBaL7SK3cgXDq858db41Az
         ltvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098838; x=1796703638;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=Ob45LBDJieJbwwS5nnNNodNODVHH/DKN/tkeJGbECHmsE+TeDk8L5/vz7wVLk6VFvk
         G0+8IVGbWoR8j/fYVkVMo2P2GBhHvxGk4MZUZ0o3iPrqHqwLCUdtPMh+QQIl/2x5Oop2
         NpBxC3Lll6JxihEz1c+zE4M2wJYYr0b3iuUcLqxQpgM6qr9LmKj0Fs8dSZZIR8fneTiN
         fBxaM5SCWb/GqTh6BnFkyD077zs6PAaA21vygnegvgIuXmINJ3QFpeNmC9oPk6q3Jv3+
         uQ0a18fKhIUR0Zj+2/7Ho0A+JR6nIu93q6CkdybGzPtoIYN0abH6v+2xJ836WWq0jO2l
         VQOQ==
X-Forwarded-Encrypted: i=1; AL+hErG+Si76zL+TGIJn8ANL389KjqFA0XgzfH1XvjCQHSWlPToh0j37CLtBxutnJ2rdKB5JMsZwQlM9UPQeYHVonQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pPMvXoO72yiNqvn7xEPhdOuq+0rbtcgra5aMZGUY91zVcQp9s
	35DhM1ugavZVhq07ckDqMSvrg0THJzmYN0/iv1sw0lzAl+Vj+H0oAxnC
X-Gm-Gg: AZFdTZcLocU0ptZ8g/ef+A3lkEXKU3fE/6HgOtUt2L/CLmysINdBXmQTGk/Fc+cSO/w
	uqJ1jxOEfJJ1/CkTFIDTwtSgcCmYi37btdGdUr6X/2mm4I+3tfIet2yoAOGuCTjfAI3U4kZjg5q
	YMf2chBxutgKjj0QL4jzT4WLv1kT+n/lI/rgha5l4DWPovdsdRewrrF9Fd5XcAG/nVvLpr1J/BH
	yC4VM2fyIVm80ucNrzXyxiuyPK2qXhrJfARxSTk4Tk3waP5sVVNeKDiXpg9Zj83XsMnnm4P6GOX
	nDE6KJYWTaehJ1eWC08cf0xBaMioVN+52U1kWUU5OuBxs8DEVRxk4kx2jLyEgxxG7tmOa6F2QJH
	CxHT+JBXKzcwQkD5UloOkkZAti60P/7ho4/jEa5jml/N1QthEFsVVzLdZftCEmx8VVV/t7gQbPK
	20rtJxEMSmPbkf9RvBNhHPY1zRlZDaXk67w6NoIggvWhK63ewKs50GYH8+jqCjRRtiend2Q2h/d
	iW2PB1XtytmAmNzqf5PRa0CnZgcV1MIveOoKM16KCmGfjhXM8TyBhMUpgZLQwkUJ/vW3pAKVkZ2
	UKZNmHwCCMCqKq1Cjn+yizz/s0AHo3TM1fIj+g==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b41c989fecmr32414075a91.49.1796098837683;
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.215.191])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm58711082a91.2.2026.11.30.20.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: Re: [PATCH] rust: alloc: reject offline NUMA nodes in allocator
Date: Tue,  1 Dec 2026 12:20:13 +0800
Message-ID: <20261201042013.107172-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
References: <20261120021633.12274-1-yusq77@gmail.com>
 <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On 11/20/26 10:47, Vlastimil Babka (SUSE) wrote:=0D
> IIRC we however don't remove node data on offline, so the NULL dereferenc=
e=0D
> won't happen?=0D
=0D
You're right -- offlining does not free NODE_DATA, so the v1 commit message=
=0D
was wrong about that causal link.=0D
=0D
The GPF comes from never-possible node ids that are still < MAX_NUMNODES:=0D
NumaNode::new() accepts them, but free_area_init() only initializes NODE_DA=
TA=0D
for possible nodes, so NODE_DATA(nid) stays NULL. I hit that with=0D
possible/online =3D {0} and nid =3D 2 under KASAN.=0D
=0D
I'll keep the node_online() check (never-possible nodes are never online, a=
nd=0D
it also matches warn_if_node_offline() for offline nodes) and send a v2 tha=
t=0D
fixes the commit message and comments.=0D
=0D
Thanks,=0D
Franklin-Qi=0D
