Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746260;
	b=rhYwscfqJCuTtRFs9khBL4boQZzrhMSnSz800G8xvRS8xdzuhJbVcEBzMI2wYSQeNork
	 A5De5csokjOBmfVVH5H/2BkeaL1w5UUzR6fkYnCE7p35fivPty4YdxYyXd2sTEpwRT7Cz
	 f8Ng/lf5/yzdmyNT1upHQOtzhGvUb3leCDqrPJjz9yLZWT/1jELCllMh1cSK69D4+enh5
	 esdDEHnAqphct1GNS8S2cQGNecYhG9ijF0To7zRxy0tUXVwQAu6B5MXZkn2iYm2/TDiuK
	 x1++S5laVutvuhziXcu6z8aaihCl6KT+oGRCQllPymBsJT2Je+BAIb3wuz/MztH32KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
	b=kDAZYpz7KbksgvRepbP1WLOvtYY5cw6YXXkuREGZmBdoGo2buWfICbao6ozUsjW6oPPk
	 d91bzJFaKUQXyofLoDiJEq3rUFYSq54hNuSku0snmKjy85mL40+yI5q8CHlTuYhNNplBY
	 vUbLcd9fej0dhdteHsYpLt4c/Ka6hU2VXFOWnBqNypwMjbqd6XWLBEBwII+AT6+ExPqbK
	 otkFaqzD3NlD8KQs7BGqA2WXwTMvTXTezC6mfIlTs02C3RhMOudTMFQnhQ4Qa7/m54zX7
	 ryJHco/BdWgBF2H9xzVAsStHHa3jwgaehg+fJ6NOkI6wmSfarXtZ8KiXFcrUGuJQLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYQLDDQa;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A64D606A32F
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 16:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A64D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYQLDDQa
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so9621828eec.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 08:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746259; x=1797351059; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
        b=dYQLDDQaRmNrxjsW8neNTmSwI4t/L5J1Mo91Zit/WsUg8OtfALqwt97S5euniwveHl
         dyPdCbFJ2ChjFHQqoXwP898CiczoVpwvQepDc7DAL4lbzzcDqiCmazrE4CB5sKequmXi
         4UeH5LRxjZZvW16Fc3PPdQey80t9JEDcT6QUZzLPkg07/n4VrEODFuE0KyGKhRpXpnYI
         Mu1BKhsqpI7EHJO3VxhNDOMbazA2Pt13XfyyDacuOs0wdVjpwWPdmcrkaz3y5oU0KHtz
         LglmisdoskWlk/XJ/U+ViqoER+szXoghuDSzdP1Ob9Cf4t09FR+PivXYDSqL5DAVyWxG
         JBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746259; x=1797351059;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Inox2cICgl0cX2Uv8iRAJJz1e7vNLHeUZGYMOIEVkbY=;
        b=d+xhQXEAMw0PGtGRX6Pq8SpU/P7rIaa/PNc5NAoe1/UuZVq27kI0U1pJ3mr3AW3zzm
         C+45Eh1/szYGDdpdRIsQRFR3gss0vcwGH2f5BrJT5jjKNuVzjMjZm56FgytVRi9IGc6p
         QFeBhU91UEt9XsF3uWWXpOwUWe6aXhhazlCoUoVHJAwkiof8De4dhJ+arTosGoyFx+Hd
         jdqQjtgFL2qUqoe36xjgruEvwlZrZ0RHTSPbO87KS45ToV9StntcB5lhcEVqqO0O+SWQ
         M6VeyCamLRNROe1h9zVmrDNX1kGvloutqIykTtoOqhEov/9yhcL9eg2SHW/8VL5hOG9o
         exsw==
X-Forwarded-Encrypted: i=1; AL+hErHoPytzCRZljVJziCX49d0eCi6KtEoUaGoLfHsUoQ9ZaVoK7FUpD/e5zgQHaA6ImXdvr1nE3WowB/njlzuhzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/kUU71PxdOM67H1xoV42efcdewfRaq1sXDn2BPKu4dACdSIVzf
	Zi14GuuDFSubHJKe914uimjcqy2BYYcnU9yCbyuVtDi8355PSJgafWU=
X-Gm-Gg: AZFdTZdQ1Qmv3sV405xfCEm9Sho3pf55mvS/LETIch1pF2vTip5r+8aApiAnMztoFw1
	TNiOHvl5l7rO8p4Tb9q1HYz1T0xTRbxYRjMzAMg3kOsj9ebJRhTm/Ox5iftlNXen3ew4APuoGYY
	cflBynee1g5zJGo9vdRqJNZ+ShwRHmdcsRLY1OzJsAnaUDqVujgYmzEgGCvi3u+EbifVPuCppgT
	IBUSAnfWFbbsEVkytSpQw1HjbN5LmQDT782eHhRv0RgbMi1OtNpYvGYgAlg+gCWqASRDw5/KVu4
	HgJeJCSJYO4rdAQAIc7xZcj5T77uKCHwRjf2x5YoFyVDihkeSUbH5G8X9u2PScfJSX6ApD3hZ3G
	aKYpT/WWXZ6qrsilAeLxfBkC00UuMtgZLjBDkftDWqdY5KTTvavWwTLJCKEBD71EDNv7f05vXE0
	lmyG4EiLLLHpt9SnjdXPdmLfslQ7HNqGuor827q8qXZXa6eu4IPexs/CwEU+HOCt3zV87fLEX86
	gTffAPq2CS9XLuHWZJGyyviGLmNlIsNAFXR3vlgfb9TrJi6T6Yx06cg8VurTsQl7ItX2s2UxAJ0
	yd9R8lTw5kjtJr/F9W7w9Mt1WA14s7tsaBZAUilLvPJ2IXvT+ujre+JjJaducC06K1+MZuPZA3v
	fOWxmnjmEc2G9hoH4lf6YNPHZX8sDD/Wb1jBUUhe8
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr14873273eec.30.1796746258379;
        Tue, 08 Dec 2026 08:10:58 -0800 (PST)
Received: from localhost.localdomain ([186.158.238.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm56757916eec.4.2026.12.08.08.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:10:57 -0800 (PST)
From: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: =?UTF-8?q?Nicol=C3=A1s=20Antinori?= <nico.antinori.7@gmail.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	k@chaosmail.tech,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [RFC PATCH 0/2] add platform device registration abstractions
Date: Tue,  8 Dec 2026 13:09:22 -0300
Message-ID: <cover.1796745115.git.nico.antinori.7@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

This patch series implements a safe abstraction for platform device
registration (with `platform_device_register_full()`), following the
`Registration` pattern used elsewhere where dropping the guard
unregisters the device.

This would be used by the Asahi Linux AOP (at the moment downstream)
driver [1] to register subdevices. The series consists of two patches:

1. Implementation of the registration interface.

I tried to keep the interface as minimal as possible, implementing only
the elements needed by the AOP driver. There are a few design choices
that may need review:

- `DeviceHierarchy` trait: Indicates via the type system whether the
  device we are trying to register is a `Root` or `Child` device. I
  believe doing things this way has some advantages:

  - It is made explicit in the code whether the device we are
    registering is a child or root.

  - Requires a parent when registering a `Child` device via
    `PlatformDeviceInfo::new()`, using the type system to avoid
    registering a child device without declaring a parent.

  - This would allow expanding the implementation to use `Devres` (as
    done in pwm [2] and cpufreq [3]) along with manually handled
    `Registration` structs if needed and using the type system to
    require a `Bound` device. For example:

    pub fn try_new_full_foreign_owned(
        pdev_info: PlatformDeviceInfo<'_, Child<'_, device::Bound>>,
    ) -> Result<()> {
        let parent_dev = pdev_info.parent;
        let registration = Self::try_new_full(pdev_info)?;
        devres::register(parent_dev, registration, GFP_KERNEL)
    }

  - `Copy + 'static` bound on `PlatformDeviceInfo::set_data()`: Chosen
    to keep the interface safe and because those bounds are sufficient
    for AOP's current use case.
    When creating a new device with `platform_device_register_full()`,
    the C code makes a `kmemdup()` of the data passed to `set_data()`. I
    ask for `Copy` to avoid structs that, for example contain a `KBox`,
    and `'static` to avoid structs that contain borrowed data that may
    outlive the platform device registration.

That being said:

- Is the `DeviceHierarchy` trait an overkill? would asking for a
  `parent: Option<...>` be enough?
- Are `Root` and `Child` the right names?

2. `platform_data` accessor for `platform::Device`.

Adds `platform::Device::platform_data::<T>()` to retrieve device data
without using raw bindings directly. It is `unsafe` (the caller must
guarantee that the data is `T` or is null) and is used by AOP subdevice
drivers [3][4].

The implementation was tested with a mock module and devices an in the
Asahi tree as well with a M3 MBP. I will reply to this message with the
code of the mock module and the logs to keep the cover letter concise.

Regards,
Nicolás

[1] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/soc/apple/aop.rs#L686-L700
[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/rust/kernel/pwm.rs#n684
[3] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/rust/kernel/cpufreq.rs#n1075
[4] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/iio/common/aop_sensors/aop_als.rs#L124
[5] https://github.com/AsahiLinux/linux/blob/201be96df5654336bdcbe1da2103f193d7a0b940/drivers/iio/common/aop_sensors/aop_las.rs#L51

Nicolás Antinori (2):
  rust: platform: add device registration abstraction
  rust: platform: add platform_data method to `Device`

 rust/kernel/platform.rs | 215 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 213 insertions(+), 2 deletions(-)

--
2.47.3

